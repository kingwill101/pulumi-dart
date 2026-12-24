// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouterBgpPeerBfdResponse({
  /// The minimum interval, in milliseconds, between BFD control packets received from the peer router. The actual value is negotiated between the two routers and is equal to the greater of this value and the transmit interval of the other router. If set, this value must be between 1000 and 30000. The default is 1000.
  required final pulumi.Input<int> minReceiveInterval,

  /// The minimum interval, in milliseconds, between BFD control packets transmitted to the peer router. The actual value is negotiated between the two routers and is equal to the greater of this value and the corresponding receive interval of the other router. If set, this value must be between 1000 and 30000. The default is 1000.
  required final pulumi.Input<int> minTransmitInterval,

  /// The BFD session initialization mode for this BGP peer. If set to ACTIVE, the Cloud Router will initiate the BFD session for this BGP peer. If set to PASSIVE, the Cloud Router will wait for the peer router to initiate the BFD session for this BGP peer. If set to DISABLED, BFD is disabled for this BGP peer. The default is PASSIVE.
  required final pulumi.Input<String> mode,

  /// The number of consecutive BFD packets that must be missed before BFD declares that a peer is unavailable. If set, the value must be a value between 5 and 16. The default is 5.
  required final pulumi.Input<int> multiplier,

  /// The BFD packet mode for this BGP peer. If set to CONTROL_AND_ECHO, BFD echo mode is enabled for this BGP peer. In this mode, if the peer router also has BFD echo mode enabled, BFD echo packets will be sent to the other router. If the peer router does not have BFD echo mode enabled, only control packets will be sent. If set to CONTROL_ONLY, BFD echo mode is disabled for this BGP peer. If this router and the peer router have a multihop connection, this should be set to CONTROL_ONLY as BFD echo mode is only supported on singlehop connections. The default is CONTROL_AND_ECHO.
  required final pulumi.Input<String> packetMode,

  /// The BFD session initialization mode for this BGP peer. If set to ACTIVE, the Cloud Router will initiate the BFD session for this BGP peer. If set to PASSIVE, the Cloud Router will wait for the peer router to initiate the BFD session for this BGP peer. If set to DISABLED, BFD is disabled for this BGP peer. The default is DISABLED.
  required final pulumi.Input<String> sessionInitializationMode,

  /// The minimum interval, in milliseconds, between BFD control packets transmitted to and received from the peer router when BFD echo mode is enabled on both routers. The actual transmit and receive intervals are negotiated between the two routers and are equal to the greater of this value and the corresponding interval on the other router. If set, this value must be between 1000 and 30000. The default is 5000.
  required final pulumi.Input<int> slowTimerInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minReceiveInterval': minReceiveInterval,
      'minTransmitInterval': minTransmitInterval,
      'mode': mode,
      'multiplier': multiplier,
      'packetMode': packetMode,
      'sessionInitializationMode': sessionInitializationMode,
      'slowTimerInterval': slowTimerInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minReceiveInterval: pulumi.decodeInput(
        map['minReceiveInterval'],
        pulumi.decodeInt,
      ),
      minTransmitInterval: pulumi.decodeInput(
        map['minTransmitInterval'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      multiplier: pulumi.decodeInput(map['multiplier'], pulumi.decodeInt),
      packetMode: pulumi.decodeInput(map['packetMode'], pulumi.decodeString),
      sessionInitializationMode: pulumi.decodeInput(
        map['sessionInitializationMode'],
        pulumi.decodeString,
      ),
      slowTimerInterval: pulumi.decodeInput(
        map['slowTimerInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
