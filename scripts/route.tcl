setDesignMode -bottomRoutingLayer 1
setDesignMode -topRoutingLayer 7 

setNanoRouteMode -route_detail_fix_antenna true

routeDesign -globalDetail

verifyConnectivity 
ecoRoute 

verify_drc -limit 0

setNanoRouteMode -route_with_eco true
setNanoRouteMode -route_antenna_diode_insertion true
setNanoRouteMode -route_antenna_cell_name ANTENNA
editDelete -regular_wire_with_drc
ecoRoute

setAnalysisMode -analysisType onChipVariation
timeDesign -postRoute
timeDesign -postRoute -hold

saveDesign ./design/route_done.enc
streamOut -merge {../libs/gds/gsclib045.gds ../libs/gds/gsclib045_hvt.gds ../libs/gds/gsclib045_lvt.gds} ./outputs/final.gds 
