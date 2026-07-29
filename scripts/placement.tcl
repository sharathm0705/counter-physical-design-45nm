checkDesign -floorplan
checkFPlan -reportUtil

setPlaceMode -place_detail_check_route true
setPlaceMode -place_global_max_density 0.70
setPlaceMode -place_global_uniform_density true

set_interactive_constraint_modes [all_constraint_modes -active]

setDesignMode -topRoutingLayer 7
setDesignMode -bottomRoutingLayer 1

set_analysis_view -setup func_ss -hold func_ff

place_design
checkPlace
refinePlace
place_opt_design

saveDesign ./design/placement_done.enc
reportCongestion -3d -overflow
timeDesign -preCTS -outDir ./reports/placement -prefix prects
