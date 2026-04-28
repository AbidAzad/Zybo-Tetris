# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "clockFrequencyHz" -parent ${Page_0}
  ipgui::add_param $IPINST -name "firstRepeatMs" -parent ${Page_0}
  ipgui::add_param $IPINST -name "leftThreshold" -parent ${Page_0}
  ipgui::add_param $IPINST -name "pollHz" -parent ${Page_0}
  ipgui::add_param $IPINST -name "repeatMs" -parent ${Page_0}
  ipgui::add_param $IPINST -name "rightThreshold" -parent ${Page_0}
  ipgui::add_param $IPINST -name "spiClockHz" -parent ${Page_0}


}

proc update_PARAM_VALUE.clockFrequencyHz { PARAM_VALUE.clockFrequencyHz } {
	# Procedure called to update clockFrequencyHz when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.clockFrequencyHz { PARAM_VALUE.clockFrequencyHz } {
	# Procedure called to validate clockFrequencyHz
	return true
}

proc update_PARAM_VALUE.firstRepeatMs { PARAM_VALUE.firstRepeatMs } {
	# Procedure called to update firstRepeatMs when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.firstRepeatMs { PARAM_VALUE.firstRepeatMs } {
	# Procedure called to validate firstRepeatMs
	return true
}

proc update_PARAM_VALUE.leftThreshold { PARAM_VALUE.leftThreshold } {
	# Procedure called to update leftThreshold when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.leftThreshold { PARAM_VALUE.leftThreshold } {
	# Procedure called to validate leftThreshold
	return true
}

proc update_PARAM_VALUE.pollHz { PARAM_VALUE.pollHz } {
	# Procedure called to update pollHz when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.pollHz { PARAM_VALUE.pollHz } {
	# Procedure called to validate pollHz
	return true
}

proc update_PARAM_VALUE.repeatMs { PARAM_VALUE.repeatMs } {
	# Procedure called to update repeatMs when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.repeatMs { PARAM_VALUE.repeatMs } {
	# Procedure called to validate repeatMs
	return true
}

proc update_PARAM_VALUE.rightThreshold { PARAM_VALUE.rightThreshold } {
	# Procedure called to update rightThreshold when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.rightThreshold { PARAM_VALUE.rightThreshold } {
	# Procedure called to validate rightThreshold
	return true
}

proc update_PARAM_VALUE.spiClockHz { PARAM_VALUE.spiClockHz } {
	# Procedure called to update spiClockHz when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.spiClockHz { PARAM_VALUE.spiClockHz } {
	# Procedure called to validate spiClockHz
	return true
}


proc update_MODELPARAM_VALUE.clockFrequencyHz { MODELPARAM_VALUE.clockFrequencyHz PARAM_VALUE.clockFrequencyHz } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.clockFrequencyHz}] ${MODELPARAM_VALUE.clockFrequencyHz}
}

proc update_MODELPARAM_VALUE.spiClockHz { MODELPARAM_VALUE.spiClockHz PARAM_VALUE.spiClockHz } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.spiClockHz}] ${MODELPARAM_VALUE.spiClockHz}
}

proc update_MODELPARAM_VALUE.pollHz { MODELPARAM_VALUE.pollHz PARAM_VALUE.pollHz } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.pollHz}] ${MODELPARAM_VALUE.pollHz}
}

proc update_MODELPARAM_VALUE.firstRepeatMs { MODELPARAM_VALUE.firstRepeatMs PARAM_VALUE.firstRepeatMs } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.firstRepeatMs}] ${MODELPARAM_VALUE.firstRepeatMs}
}

proc update_MODELPARAM_VALUE.repeatMs { MODELPARAM_VALUE.repeatMs PARAM_VALUE.repeatMs } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.repeatMs}] ${MODELPARAM_VALUE.repeatMs}
}

proc update_MODELPARAM_VALUE.leftThreshold { MODELPARAM_VALUE.leftThreshold PARAM_VALUE.leftThreshold } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.leftThreshold}] ${MODELPARAM_VALUE.leftThreshold}
}

proc update_MODELPARAM_VALUE.rightThreshold { MODELPARAM_VALUE.rightThreshold PARAM_VALUE.rightThreshold } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.rightThreshold}] ${MODELPARAM_VALUE.rightThreshold}
}

