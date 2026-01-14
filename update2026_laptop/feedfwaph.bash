#!/bin/bash
# A quick hack. Edit as needed.

set -euo pipefail

PWD_ABS="$(pwd)"

if [[ "$PWD_ABS" == /home/* ]]; then
  ME="${PWD_ABS#/home/}"
  ME="${ME%%/*}"
else
  ME="$(whoami)"
fi
export ME

HOMEDIR="/home/${ME}"

SPB=20  # scenarios per bundle
NB=50   # number of scenarios after bundling EDIT THIS!!!!!
MPSDIR="sslp_10_50_1000_b${SPB}_${NB}"

# ---------------------- Paths, etc (customize via env vars) ------------------
# edit this for your installation or, better, supply MPISPPYPATH
MPISPPYPATH="${MPISPPYPATH:-${HOMEDIR}/Documents/Research/DLWFORKS/mpi-sppy-1}"

INSTANCE_NAME="sslp_10_50_1000"
MODULE="${MODULE:-${MPISPPYPATH}/examples/sslp/sslp}"
MODARGS="${MODARGS:---instance-name=$INSTANCE_NAME --sslp-data-path=../sslp_pysp}"
MPISPPY="${MPISPPY:-${MPISPPYPATH}/mpisppy/generic_cylinders.py}"
RHO="${RHO:-1}"

# because of the write-scenario-lp this should quit after writing
#  so the solver should not matter
mpiexec -np 1 \
	python -m mpi4py "${MPISPPY}" \
  --module-name "${MODULE}" \
  ${MODARGS} \
  --scenarios-per-bundle=${SPB} \
  --default-rho "${RHO}" \
  --solver-name "gurobi" \
  --max-iterations 0 \
  --write-scenario-lp-mps-files-dir "${MPSDIR}"
