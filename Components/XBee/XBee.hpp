// ======================================================================
// \title  XBee.hpp
// \author pi
// \brief  hpp file for XBee component implementation class
// ======================================================================

#ifndef Com_XBee_HPP
#define Com_XBee_HPP

#include "Components/XBee/XBeeComponentAc.hpp"

namespace Com {

class XBee final : public XBeeComponentBase {
  public:
    // ----------------------------------------------------------------------
    // Component construction and destruction
    // ----------------------------------------------------------------------

    //! Construct XBee object
    XBee(const char* const compName  //!< The component name
    );

    //! Destroy XBee object
    ~XBee();

  private:
    // ----------------------------------------------------------------------
    // Handler implementations for typed input ports
    // ----------------------------------------------------------------------

    //! Handler implementation for dataIn
    //!
    //! Data to be sent on the wire (coming in to the component)
    void dataIn_handler(FwIndexType portNum,  //!< The port number
                        Fw::Buffer& data,
                        const ComCfg::FrameContext& context) override;

    //! Handler implementation for dataReturnIn
    //!
    //! Port receiving back ownership of buffer sent out on dataOut
    void dataReturnIn_handler(FwIndexType portNum,  //!< The port number
                              Fw::Buffer& data,
                              const ComCfg::FrameContext& context) override;

    //! Handler implementation for readyIn
    //!
    //! called when the uart driver is "ready" to send
    void readyIn_handler(FwIndexType portNum  //!< The port number
                         ) override;

    //! Handler implementation for recvIn
    void recvIn_handler(FwIndexType portNum,  //!< The port number
                        Fw::Buffer& buffer,
                        const Drv::ByteStreamStatus& status) override;
};

}  // namespace Com

#endif
