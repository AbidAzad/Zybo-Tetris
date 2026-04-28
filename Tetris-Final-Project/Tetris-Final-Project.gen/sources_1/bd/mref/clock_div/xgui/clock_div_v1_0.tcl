# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "inputFrequencyHz" -parent ${Page_0}
  ipgui::add_param $IPINST -name "outputFrequencyHz" -parent ${Page_0}


}

proc update_PARAM_VALUE.inputFrequencyHz { PARAM_VALUE.inputFrequencyHz } {
	# Procedure called to update inputFrequencyHz when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.inputFrequencyHz { PARAM_VALUE.inputFrequencyHz } {
	# Procedure called to validate inputFrequencyHz
	return true
}

proc update_PARAM_VALUE.outputFrequencyHz { PARAM_VALUE.outputFrequencyHz } {
	# Procedure called to update outputFrequencyHz when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.outputFrequencyHz { PARAM_VALUE.outputFrequencyHz } {
	# Procedure called to validate outputFrequencyHz
	return true
}


proc update_MODELPARAM_VALUE.inputFrequencyHz { MODELPARAM_VALUE.inputFrequencyHz PARAM_VALUE.inputFrequencyHz } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.inputFrequencyHz}] ${MODELPARAM_VALUE.inputFrequencyHz}
}

proc update_MODELPARAM_VALUE.outputFrequencyHz { MODELPARAM_VALUE.outputFrequencyHz PARAM_VALUE.outputFrequencyHz } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.outputFrequencyHz}] ${MODELPARAM_VALUE.outputFrequencyHz}
}

