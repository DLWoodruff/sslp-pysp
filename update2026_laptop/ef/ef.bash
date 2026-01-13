SOLVER="gurobi"
INSTANCE_NAME="sslp_10_50_2000"
#INSTANCE_NAME="sslp_15_45_15"
# relative paths are from somewhere in the sslp-pysp repo directory structure

MSHOME="/home/dlw/Documents/Research/DLWFORKS/mpi-sppy-1"
SLHOME="${MSHOME}/examples/sslp"
echo "^^^ sslp ef ^^^"
python -u  ${MSHOME}/mpisppy/generic_cylinders.py --module-name ${SLHOME}/sslp --sslp-data-path ../../sslp_pysp --instance-name ${INSTANCE_NAME} --EF-solver-name ${SOLVER} --EF --tee-EF --EF-mipgap 0.2

###--max-iterations 10 --max-solver-threads 4 --default-rho 1 --fwph-hub --xhatshuffle --rel-gap 1e-6 --abs-gap 1e-6 --scenarios-per-bundle=${SPB} --iter0-mipgap=0.0 --iterk-mipgap=0.0  --surrogate-nonant --solver-options="NodeLimit=1000"


##--solver-options="timelimit=300" 
# --solver-log-dir=./sslp_logs
# --solver-options="MAXNODE=10000"   xpress; mip.limits.nodes in cplex
# --solver-options="NodeLimit=10000"  gurobi
# --solver-options="mip.limits.nodes=10000"  # cplex
cd ..
