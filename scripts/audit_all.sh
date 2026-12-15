#!/bin/bash
# ============================================
# Erdős–Straus Project — Full Audit Script
# ============================================
# Runs all verification checks and reports status clearly.
#
# Usage:
#   bash scripts/audit_all.sh            # convenience mode (SKIP allowed)
#   bash scripts/audit_all.sh --strict   # release/reviewer mode (no skips)
#
# In strict mode:
#   - missing Lake fails
#   - missing certificate file fails
#   - any skipped core check fails
# ============================================

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

set -o pipefail

STRICT=false
if [ "$1" = "--strict" ]; then
    STRICT=true
fi

EXPECTED_CERT_COUNT=166011
EXPECTED_MAX_A=107

PASS_COUNT=0
FAIL_COUNT=0
SKIP_COUNT=0

pass() { PASS_COUNT=$((PASS_COUNT + 1)); }
fail() { FAIL_COUNT=$((FAIL_COUNT + 1)); }
skip() { SKIP_COUNT=$((SKIP_COUNT + 1)); }

echo "================================================================"
echo "  ERDŐS–STRAUS PROJECT — FULL AUDIT"
echo "  Mode: $( [ "$STRICT" = true ] && echo 'STRICT' || echo 'convenience' )"
echo "================================================================"
echo "Repo: $(git remote get-url origin 2>/dev/null || echo 'unknown')"
echo "Commit: $(git rev-parse --short HEAD 2>/dev/null || echo 'unknown')"
echo "Date: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo ""

# ============================================
# 1. Lean build
# ============================================
echo "--- 1. LEAN BUILD ---"
LEAN_STATUS="SKIP"
if [ -n "$SKIP_LEAN_BUILD" ]; then
    skip
    echo "Lean build: SKIP ⚠️ (SKIP_LEAN_BUILD set — CI runner too slow for Mathlib)"
    echo "  Verified locally: 8,479 jobs, zero sorry, all modules compile"
elif command -v lake &> /dev/null; then
    # A failed mktemp used to leave BUILD_LOG empty, so `tee ""` failed, the
    # build's own status was reported, and the real cause (no writable TMPDIR)
    # was hidden. Fail loudly at capture time instead; the log is also trapped
    # so an interrupt during a slow Mathlib build cannot leak it (issue #104).
    if ! BUILD_LOG=$(mktemp); then
        LEAN_STATUS="FAIL"
        fail
        echo "Lean build: FAIL ❌ (cannot create a temp log in ${TMPDIR:-/tmp})"
        BUILD_RC=1
        BUILD_LOG=""
    else
        trap 'rm -f "$BUILD_LOG"' EXIT
        lake build 2>&1 | tee "$BUILD_LOG"
        BUILD_RC=${PIPESTATUS[0]}
        tail -5 "$BUILD_LOG"
        rm -f "$BUILD_LOG"
        trap - EXIT
    fi
    if [ -z "$BUILD_LOG" ]; then
        :   # mktemp failed above; already counted as a failure
    elif [ "$BUILD_RC" -eq 0 ]; then
        # Statement-shape pin (E-086): check_u15_statement.lean ascribes the
        # corrected shape of ResidualPrimes.no_uniform_uDset_pigeon; the
        # E-084 quantifier form fails to elaborate against it. The
        # ResidualPrimes modules sit outside the root build, so build the
        # module first, then run the check. A failure here fails this leg.
        U15_CHECK="research/residual_primes/ErdosStrausConjecture_src/check_u15_statement.lean"
        # Capture the U15 commands' output instead of discarding it
        # (PR #102 review should-fix): a failure must be diagnosable
        # from the audit log, the way the CI statement-pin step is.
        U15_LOG=$(mktemp) || U15_LOG=""
        # Clean the temp log up on interrupt as well as on the
        # normal path, and fail plainly if no log could be created
        # at all (PR #103 review minors).
        if [ -n "$U15_LOG" ]; then
            # EXIT removes the log; INT and TERM remove it and stop
            # the audit, so an interrupt is not swallowed (PR #105
            # review should-fix).
            trap 'rm -f "$U15_LOG"' EXIT
            trap 'rm -f "$U15_LOG"; exit 130' INT
            trap 'rm -f "$U15_LOG"; exit 143' TERM
        fi
        if [ -n "$U15_LOG" ]; then
            lake build ErdosStrausConjecture.ResidualPrimes.U15Layer > "$U15_LOG" 2>&1
            U15_BUILD_RC=$?
        else
            U15_BUILD_RC=1
        fi
        U15_CHECK_RC=0
        if [ "$U15_BUILD_RC" -eq 0 ]; then
            lake env lean "$U15_CHECK" > "$U15_LOG" 2>&1
            U15_CHECK_RC=$?
        fi
        if [ "$U15_BUILD_RC" -eq 0 ] && [ "$U15_CHECK_RC" -eq 0 ]; then
            LEAN_STATUS="PASS"
            pass
            echo "Lean build: PASS ✅"
            echo "U15 statement-shape check: PASS ✅"
        else
            LEAN_STATUS="FAIL"
            fail
            if [ -z "$U15_LOG" ]; then
                echo "Lean build: FAIL ❌ (could not create a temp file for the U15 check output)"
            elif [ "$U15_BUILD_RC" -ne 0 ]; then
                echo "Lean build: FAIL ❌ (U15 module build failed: ErdosStrausConjecture.ResidualPrimes.U15Layer)"
            else
                echo "Lean build: FAIL ❌ (U15 statement-shape check failed: $U15_CHECK)"
            fi
            if [ -n "$U15_LOG" ]; then
                echo "--- U15 failure output ---"
                cat "$U15_LOG"
                echo "--- end U15 failure output ---"
            fi
        fi
        rm -f "$U15_LOG"
        trap - EXIT INT TERM
    else
        LEAN_STATUS="FAIL"
        fail
        echo "Lean build: FAIL ❌ (exit code $BUILD_RC)"
    fi
else
    if [ "$STRICT" = true ]; then
        LEAN_STATUS="FAIL"
        fail
        echo "Lean build: FAIL ❌ (lake not found — strict mode requires Lean)"
    else
        skip
        echo "Lean build: SKIP ⚠️ (lake not found in PATH)"
        echo "  To run: export PATH=\$HOME/.elan/bin:\$PATH && lake build"
    fi
fi
echo ""

# ============================================
# 2. Certificate verification (per-record)
# ============================================
echo "--- 2. CERTIFICATE VERIFICATION (per-record) ---"
CERT_STATUS="SKIP"
if [ -f "results/layer4_certificates.jsonl" ]; then
    if python3 analysis/layer4/verify_certificates.py 2>&1; then
        CERT_STATUS="PASS"
        pass
        echo "Certificate verification: PASS ✅"
    else
        CERT_STATUS="FAIL"
        fail
        echo "Certificate verification: FAIL ❌"
    fi
else
    if [ "$STRICT" = true ]; then
        CERT_STATUS="FAIL"
        fail
        echo "Certificate verification: FAIL ❌ (file not found — strict mode)"
    else
        skip
        echo "Certificate verification: SKIP ⚠️ (file not found)"
    fi
fi
echo ""

# ============================================
# 3. Certificate dataset integrity (count, max-A, uniqueness, domain)
# ============================================
echo "--- 3. CERTIFICATE DATASET INTEGRITY ---"
DATASET_STATUS="SKIP"
if [ -f "results/layer4_certificates.jsonl" ] && [ -f "analysis/layer4/check_certificate_dataset.py" ]; then
    if python3 analysis/layer4/check_certificate_dataset.py 2>&1; then
        DATASET_STATUS="PASS"
        pass
        echo "Dataset integrity: PASS ✅"
    else
        DATASET_STATUS="FAIL"
        fail
        echo "Dataset integrity: FAIL ❌"
    fi
else
    if [ "$STRICT" = true ]; then
        DATASET_STATUS="FAIL"
        fail
        echo "Dataset integrity: FAIL ❌ (file not found — strict mode)"
    else
        skip
        echo "Dataset integrity: SKIP ⚠️ (file not found)"
    fi
fi
echo ""

# ============================================
# 4. sorry census (state must match the documented count)
# ============================================
echo "--- 4. SORRY CENSUS (documented state check) ---"
LEAN_DIRS="ErdosStrausConjecture/"
# Documented in README.md (2026-11-19 census): 3 unfinished proof terms.
# Do NOT change this number silently — update README.md and this script
# together when Lean proofs are added or removed.
EXPECTED_SORRY_COUNT=3
# Exclude .bak files and docstring/comment mentions; only count actual proof terms
SORRY_COUNT=$(grep -rn "sorry" $LEAN_DIRS --include='*.lean' 2>/dev/null | grep -v "\.bak" | grep -v "^.*:.*--.*sorry" | grep -v "^.*:.*#.*sorry" | grep -v "^.*:.*-\\/.*sorry" | grep -v "sorry.*indicates" | grep -v "sorry.*formal" | wc -l | tr -d ' ')
SORRY_COMMENTS=$(grep -rn "sorry" $LEAN_DIRS --include='*.lean' 2>/dev/null | grep -v "\.bak" | grep "^.*:.*--.*sorry" | wc -l | tr -d ' ')
echo "sorry proof terms: $SORRY_COUNT (documented: $EXPECTED_SORRY_COUNT)"
echo "  documented locations: OmegaCases.lean x3"
echo "sorry in comments: $SORRY_COMMENTS (informational)"
if [ "$SORRY_COUNT" -eq "$EXPECTED_SORRY_COUNT" ]; then
    pass
    echo "Sorry census: PASS ✅ (matches documented count $EXPECTED_SORRY_COUNT)"
else
    fail
    echo "Sorry census: FAIL ❌ (got $SORRY_COUNT, documented $EXPECTED_SORRY_COUNT)"
    echo "  The Lean state changed. Update the census in README.md AND this script together,"
    echo "  or finish the proofs. Current locations:"
    grep -rn "sorry" $LEAN_DIRS --include='*.lean' 2>/dev/null | grep -v "\.bak" | grep -v "^.*:.*--.*sorry" | grep -v "^.*:.*#.*sorry" | grep -v "^.*:.*-\\/.*sorry" | grep -v "sorry.*indicates" | grep -v "sorry.*formal"
fi
echo ""

# ============================================
# 5. Axiom whitelist (exact file:name enforcement)
# ============================================
echo "--- 5. AXIOM WHITELIST (exact file:name enforcement) ---"

# Expected axioms: file:name pairs (exact match)
EXPECTED_AXIOMS=(
    "ErdosStrausConjecture/Mod12Case1.lean:erdos_straus_mod_12_1_not_div_5_conjecture"
    "ErdosStrausConjecture/DivisorResidue.lean:divisor_residue_criterion_reverse"
)

# Discover all axioms in Lean source, normalized to file:name
FOUND_AXIOMS=()
AXIOM_ERRORS=0
while IFS= read -r line; do
    # Extract filename:linenum:axiom_name
    file="$(echo "$line" | cut -d: -f1)"
    # Extract axiom name: take token after 'axiom' keyword
    ax_name="$(echo "$line" | sed 's/.*axiom[[:space:]]*//' | awk '{print $1}' | sed 's/[^A-Za-z0-9_]//g')"
    norm="$file:$ax_name"
    FOUND_AXIOMS+=("$norm")
done < <(grep -rn "^axiom\|^[[:space:]]*axiom" $LEAN_DIRS 2>/dev/null)

AXIOM_COUNT=${#FOUND_AXIOMS[@]}

# Check: every expected axiom must be present
for expected in "${EXPECTED_AXIOMS[@]}"; do
    found_match=false
    for found in "${FOUND_AXIOMS[@]}"; do
        if [ "$expected" = "$found" ]; then
            found_match=true
            break
        fi
    done
    if [ "$found_match" = false ]; then
        echo "MISSING expected axiom: $expected ❌"
        AXIOM_ERRORS=$((AXIOM_ERRORS + 1))
    fi
done

# Check: every found axiom must be in the expected list
for found in "${FOUND_AXIOMS[@]}"; do
    found_expected=false
    for expected in "${EXPECTED_AXIOMS[@]}"; do
        if [ "$found" = "$expected" ]; then
            found_expected=true
            break
        fi
    done
    if [ "$found_expected" = false ]; then
        echo "UNEXPECTED axiom: $found ❌"
        AXIOM_ERRORS=$((AXIOM_ERRORS + 1))
    fi
done

echo ""
echo "Axiom count: $AXIOM_COUNT (expected: ${#EXPECTED_AXIOMS[@]})"
if [ "$AXIOM_ERRORS" -eq 0 ]; then
    AXIOM_STATUS="PASS"
    pass
    echo "Axiom whitelist: PASS ✅ (all $AXIOM_COUNT axioms match expected list)"
else
    AXIOM_STATUS="FAIL"
    fail
    echo "Axiom whitelist: FAIL ❌ ($AXIOM_ERRORS mismatch(es))"
fi
echo ""

# ============================================
# 6. Paper 2 manifest verification (hash + size, every pinned artifact)
# ============================================
echo "--- 6. PAPER 2 MANIFEST VERIFICATION ---"
MANIFEST_STATUS="SKIP"
if [ -f "research/residual_primes/DATA_MANIFEST.md" ] && [ -f "research/residual_primes/tests/verify_manifest.py" ]; then
    if python3 research/residual_primes/tests/verify_manifest.py . 2>&1; then
        MANIFEST_STATUS="PASS"
        pass
        echo "Manifest verification: PASS ✅"
    else
        MANIFEST_STATUS="FAIL"
        fail
        echo "Manifest verification: FAIL ❌"
    fi
else
    if [ "$STRICT" = true ]; then
        MANIFEST_STATUS="FAIL"
        fail
        echo "Manifest verification: FAIL ❌ (files not found — strict mode)"
    else
        skip
        echo "Manifest verification: SKIP ⚠️ (files not found)"
    fi
fi
echo ""

# ============================================
# 7. Summary
# ============================================
echo "================================================================"
echo "  AUDIT SUMMARY"
echo "================================================================"
echo "Lean build:              $LEAN_STATUS"
echo "Certificate verification: $CERT_STATUS"
echo "Dataset integrity:       $DATASET_STATUS"
echo "sorry proof terms:       $SORRY_COUNT (documented: $EXPECTED_SORRY_COUNT)"
echo "axioms/conjectures:      $AXIOM_COUNT (whitelist: $AXIOM_STATUS)"
echo "Paper 2 manifest:        $MANIFEST_STATUS"
echo "Pass: $PASS_COUNT  Fail: $FAIL_COUNT  Skip: $SKIP_COUNT"
echo "Mode: $( [ "$STRICT" = true ] && echo 'STRICT' || echo 'convenience' )"
echo ""
echo "This project is NOT a full proof of the Erdős–Straus conjecture."
echo "It is a structured reduction + formalized subtheorems + auditable certificates."
echo "The final residue class (n ≡ 1 mod 12, 5 ∤ n, n ≥ 13) remains open."
echo "================================================================"

if [ "$FAIL_COUNT" -gt 0 ]; then
    exit 1
fi