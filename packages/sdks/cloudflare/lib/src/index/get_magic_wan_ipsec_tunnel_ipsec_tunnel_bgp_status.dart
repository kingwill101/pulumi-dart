// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicWanIpsecTunnelIpsecTunnelBgpStatus({
  required final pulumi.Input<String> bgpState,
  required final pulumi.Input<String> cfSpeakerIp,
  required final pulumi.Input<int> cfSpeakerPort,
  required final pulumi.Input<String> customerSpeakerIp,
  required final pulumi.Input<int> customerSpeakerPort,

  /// Available values: "BGP*DOWN", "BGP*UP", "BGP_ESTABLISHING".
  required final pulumi.Input<String> state,
  required final pulumi.Input<bool> tcpEstablished,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpState': bgpState,
      'cfSpeakerIp': cfSpeakerIp,
      'cfSpeakerPort': cfSpeakerPort,
      'customerSpeakerIp': customerSpeakerIp,
      'customerSpeakerPort': customerSpeakerPort,
      'state': state,
      'tcpEstablished': tcpEstablished,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpState: pulumi.decodeInput(map['bgpState'], pulumi.decodeString),
      cfSpeakerIp: pulumi.decodeInput(map['cfSpeakerIp'], pulumi.decodeString),
      cfSpeakerPort: pulumi.decodeInput(map['cfSpeakerPort'], pulumi.decodeInt),
      customerSpeakerIp: pulumi.decodeInput(
        map['customerSpeakerIp'],
        pulumi.decodeString,
      ),
      customerSpeakerPort: pulumi.decodeInput(
        map['customerSpeakerPort'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      tcpEstablished: pulumi.decodeInput(
        map['tcpEstablished'],
        pulumi.decodeBool,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
