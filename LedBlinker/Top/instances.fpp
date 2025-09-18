module LedBlinker {

  # ----------------------------------------------------------------------
  # Base ID Convention
  # ----------------------------------------------------------------------
  #
  # All Base IDs follow the 8-digit hex format: 0xDSSCCxxx
  #
  # Where:
  #   D   = Deployment digit (1 for this deployment)
  #   SS  = Subtopology digits (00 for main topology, 01-05 for subtopologies)
  #   CC  = Component digits (00, 01, 02, etc.)
  #   xxx = Reserved for internal component items (events, commands, telemetry)
  #

  # ----------------------------------------------------------------------
  # Defaults
  # ----------------------------------------------------------------------

  module Default {
    constant QUEUE_SIZE = 10
    constant STACK_SIZE = 64 * 1024
  }

  # ----------------------------------------------------------------------
  # Active component instances
  # ----------------------------------------------------------------------

  instance rateGroup1: Svc.ActiveRateGroup base id 0x10001000 \
    queue size Default.QUEUE_SIZE \
    stack size Default.STACK_SIZE \
    priority 120

  instance rateGroup2: Svc.ActiveRateGroup base id 0x10002000 \
    queue size Default.QUEUE_SIZE \
    stack size Default.STACK_SIZE \
    priority 119

  instance rateGroup3: Svc.ActiveRateGroup base id 0x10003000 \
    queue size Default.QUEUE_SIZE \
    stack size Default.STACK_SIZE \
    priority 118

  instance cmdSeq: Svc.CmdSequencer base id 0x10004000 \
    queue size Default.QUEUE_SIZE \
    stack size Default.STACK_SIZE \
    priority 117

  # We added this during the LED Blinker tutorial
  instance led: Components.Led base id 0x10005000 \
    queue size Default.QUEUE_SIZE \
    stack size Default.STACK_SIZE \
    priority 95

  # ----------------------------------------------------------------------
  # Queued component instances
  # ----------------------------------------------------------------------


  # ----------------------------------------------------------------------
  # Passive component instances
  # ----------------------------------------------------------------------

  instance chronoTime: Svc.ChronoTime base id 0x10010000

  instance rateGroupDriver: Svc.RateGroupDriver base id 0x10011000

  instance systemResources: Svc.SystemResources base id 0x10012000

  instance linuxTimer: Svc.LinuxTimer base id 0x10013000

  # instance comDriver: Drv.TcpServer base id 0x10014000

  instance gpioDriver: Drv.LinuxGpioDriver base id 0x10015000

  # We added these during the XBee tutorial
  instance radioUartDriver: Drv.LinuxUartDriver base id 0x10016000 \
  {
        phase Fpp.ToCpp.Phases.configComponents """
        bool success = radioUartDriver.open("/dev/ttyUSB0",                // Device path
                             Drv::LinuxUartDriver::BAUD_115K,   // 115200 baud
                             Drv::LinuxUartDriver::NO_FLOW,     // No flow control
                             Drv::LinuxUartDriver::PARITY_NONE, // No parity
                             2048);
        """
        phase Fpp.ToCpp.Phases.startTasks """
        radioUartDriver.start(99, Default::STACK_SIZE);
        """
        phase Fpp.ToCpp.Phases.tearDownComponents """
        radioUartDriver.quitReadThread();
        radioUartDriver.join();
        """
  }

  instance radioXbee: Com.XBee base id 0x10017000

  instance radioBufferManager: Svc.BufferManager base id 0x10018000 \
  {
        phase Fpp.ToCpp.Phases.configObjects """
        Svc::BufferManager::BufferBins bins;
        """

        phase Fpp.ToCpp.Phases.configComponents """
        memset(&ConfigObjects::LedBlinker_radioBufferManager::bins, 0, sizeof(ConfigObjects::LedBlinker_radioBufferManager::bins));
        ConfigObjects::LedBlinker_radioBufferManager::bins.bins[0].bufferSize = 2048;
        ConfigObjects::LedBlinker_radioBufferManager::bins.bins[0].numBuffers = 64;
        radioBufferManager.setup(
            4,
            0,
            ComCcsds::Allocation::memAllocator,
            ConfigObjects::LedBlinker_radioBufferManager::bins
        );
        """

        phase Fpp.ToCpp.Phases.tearDownComponents """
        radioBufferManager.cleanup();
        """
    }

}
