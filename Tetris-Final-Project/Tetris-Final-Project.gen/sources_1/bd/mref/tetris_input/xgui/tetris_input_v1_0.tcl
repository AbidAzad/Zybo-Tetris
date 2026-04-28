# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "bypassDebounce" -parent ${Page_0}
  ipgui::add_param $IPINST -name "clockFrequencyHz" -parent ${Page_0}
  ipgui::add_param $IPINST -name "longPressMs" -parent ${Page_0}


}

proc update_PARAM_VALUE.bypassDebounce { PARAM_VALUE.bypassDebounce } {
	# Procedure called to update bypassDebounce when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.bypassDebounce { PARAM_VALUE.bypassDebounce } {
	# Procedure called to validate bypassDebounce
	return true
}

proc update_PARAM_VALUE.clockFrequencyHz { PARAM_VALUE.clockFrequencyHz } {
	# Procedure called to update clockFrequencyHz when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.clockFrequencyHz { PARAM_VALUE.clockFrequencyHz } {
	# Procedure called to validate clockFrequencyHz
	return true
}

proc update_PARAM_VALUE.longPressMs { PARAM_VALUE.longPressMs } {
	# Procedure called to update longPressMs when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.longPressMs { PARAM_VALUE.longPressMs } {
	# Procedure called to validate longPressMs
	return true
}


proc update_MODELPARAM_VALUE.clockFrequencyHz { MODELPARAM_VALUE.clockFrequencyHz PARAM_VALUE.clockFrequencyHz } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.clockFrequencyHz}] ${MODELPARAM_VALUE.clockFrequencyHz}
}

proc update_MODELPARAM_VALUE.longPressMs { MODELPARAM_VALUE.longPressMs PARAM_VALUE.longPressMs } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.longPressMs}] ${MODELPARAM_VALUE.longPressMs}
}

proc update_MODELPARAM_VALUE.bypassDebounce { MODELPARAM_VALUE.bypassDebounce PARAM_VALUE.bypassDebounce } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.bypassDebounce}] ${MODELPARAM_VALUE.bypassDebounce}
}

