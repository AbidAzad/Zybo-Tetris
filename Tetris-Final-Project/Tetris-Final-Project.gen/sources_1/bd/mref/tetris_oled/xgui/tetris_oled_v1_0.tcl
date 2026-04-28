# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "clockFrequencyHz" -parent ${Page_0}
  ipgui::add_param $IPINST -name "refreshHz" -parent ${Page_0}
  ipgui::add_param $IPINST -name "spiHalfPeriod" -parent ${Page_0}


}

proc update_PARAM_VALUE.clockFrequencyHz { PARAM_VALUE.clockFrequencyHz } {
	# Procedure called to update clockFrequencyHz when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.clockFrequencyHz { PARAM_VALUE.clockFrequencyHz } {
	# Procedure called to validate clockFrequencyHz
	return true
}

proc update_PARAM_VALUE.refreshHz { PARAM_VALUE.refreshHz } {
	# Procedure called to update refreshHz when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.refreshHz { PARAM_VALUE.refreshHz } {
	# Procedure called to validate refreshHz
	return true
}

proc update_PARAM_VALUE.spiHalfPeriod { PARAM_VALUE.spiHalfPeriod } {
	# Procedure called to update spiHalfPeriod when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.spiHalfPeriod { PARAM_VALUE.spiHalfPeriod } {
	# Procedure called to validate spiHalfPeriod
	return true
}


proc update_MODELPARAM_VALUE.clockFrequencyHz { MODELPARAM_VALUE.clockFrequencyHz PARAM_VALUE.clockFrequencyHz } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.clockFrequencyHz}] ${MODELPARAM_VALUE.clockFrequencyHz}
}

proc update_MODELPARAM_VALUE.refreshHz { MODELPARAM_VALUE.refreshHz PARAM_VALUE.refreshHz } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.refreshHz}] ${MODELPARAM_VALUE.refreshHz}
}

proc update_MODELPARAM_VALUE.spiHalfPeriod { MODELPARAM_VALUE.spiHalfPeriod PARAM_VALUE.spiHalfPeriod } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.spiHalfPeriod}] ${MODELPARAM_VALUE.spiHalfPeriod}
}

