export DESIGN_NAME = sat_mac
export PLATFORM = nangate45
export VERILOG_FILES = $(abspath $(dir $(DESIGN_CONFIG))../../../rtl/sat_mac.v)
export SDC_FILE = $(abspath $(dir $(DESIGN_CONFIG))constraint.sdc)
export CORE_UTILIZATION = 35
export PLACE_DENSITY = 0.60
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN = 1.0
