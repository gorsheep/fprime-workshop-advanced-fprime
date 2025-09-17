// ======================================================================
// \title  XBee.cpp
// \author pi
// \brief  cpp file for XBee component implementation class
// ======================================================================

#include "Components/XBee/XBee.hpp"
#include "Fw/Logger/Logger.hpp"

namespace Com {

// ----------------------------------------------------------------------
// Component construction and destruction
// ----------------------------------------------------------------------

XBee ::XBee(const char* const compName) : XBeeComponentBase(compName) {}

XBee ::~XBee() {}

// ----------------------------------------------------------------------
// Handler implementations for typed input ports
// ----------------------------------------------------------------------

void XBee ::dataIn_handler(FwIndexType portNum, Fw::Buffer& data, const ComCfg::FrameContext& context) {
    Drv::ByteStreamStatus stat = this->sendOut_out(0, data);
    this->dataReturnOut_out(0, data, context);
    // TODO don't always return success! what if the status is bad?
    Fw::Success s = Fw::Success::SUCCESS;
    this->comStatusOut_out(0, s);
    if (stat == Drv::ByteStreamStatus::OP_OK) {
        return;
    }

    Fw::Logger::log("XBee send failed with status %d\n", stat.e);

}

void XBee ::dataReturnIn_handler(FwIndexType portNum, Fw::Buffer& data, const ComCfg::FrameContext& context) {
    // driver side of the code doesn't care about ctx
    this->bufferReturnOut_out(0, data);
}

void XBee ::readyIn_handler(FwIndexType portNum) {
    Fw::Success s = Fw::Success::SUCCESS;
    this->comStatusOut_out(0, s);
}

void XBee ::recvIn_handler(FwIndexType portNum, Fw::Buffer& buffer, const Drv::ByteStreamStatus& status) {
    if (status != Drv::ByteStreamStatus::OP_OK) {
        // TODO make this an event
        Fw::Logger::log("XBee recv failed with status %d\n", status.e);
        this->bufferReturnOut_out(0, buffer);
        return;
    }
    ComCfg::FrameContext ctx;
    this->dataOut_out(0, buffer, ctx);
}

}  // namespace Com
