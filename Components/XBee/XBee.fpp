module Com {
    @ Radio component
    passive component XBee {

        import Svc.Com

        ##############################################################################
        #### Uncomment the following examples to start customizing your component ####
        ##############################################################################

        @ called when the uart driver is "ready" to send
        sync input port readyIn: Drv.ByteStreamReady

        output port sendOut: Drv.ByteStreamSend

        sync input port recvIn: Drv.ByteStreamData

        output port bufferReturnOut: Fw.BufferSend

        ###############################################################################
        # Standard AC Ports: Required for Channels, Events, Commands, and Parameters  #
        ###############################################################################
        @ Port for requesting the current time
        time get port timeCaller

        @ Port for sending command registrations
        command reg port cmdRegOut

        @ Port for receiving commands
        command recv port cmdIn

        @ Port for sending command responses
        command resp port cmdResponseOut

        @ Port for sending textual representation of events
        text event port logTextOut

        @ Port for sending events to downlink
        event port logOut

        @ Port for sending telemetry channels to downlink
        telemetry port tlmOut

        @ Port to return the value of a parameter
        param get port prmGetOut

        @Port to set the value of a parameter
        param set port prmSetOut

    }
}