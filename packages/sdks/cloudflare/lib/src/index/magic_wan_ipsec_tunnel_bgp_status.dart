// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MagicWanIpsecTunnelBgpStatus({
  final pulumi.Input<String?>? bgpState,
  final pulumi.Input<String?>? cfSpeakerIp,
  final pulumi.Input<int?>? cfSpeakerPort,
  final pulumi.Input<String?>? customerSpeakerIp,
  final pulumi.Input<int?>? customerSpeakerPort,

  /// Available values: "BGP*DOWN", "BGP*UP", "BGP_ESTABLISHING".
  final pulumi.Input<String?>? state,
  final pulumi.Input<bool?>? tcpEstablished,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpState': ?bgpState,
      'cfSpeakerIp': ?cfSpeakerIp,
      'cfSpeakerPort': ?cfSpeakerPort,
      'customerSpeakerIp': ?customerSpeakerIp,
      'customerSpeakerPort': ?customerSpeakerPort,
      'state': ?state,
      'tcpEstablished': ?tcpEstablished,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpState: pulumi.decodeOptionalInput(
        map['bgpState'],
        pulumi.decodeString,
      ),
      cfSpeakerIp: pulumi.decodeOptionalInput(
        map['cfSpeakerIp'],
        pulumi.decodeString,
      ),
      cfSpeakerPort: pulumi.decodeOptionalInput(
        map['cfSpeakerPort'],
        pulumi.decodeInt,
      ),
      customerSpeakerIp: pulumi.decodeOptionalInput(
        map['customerSpeakerIp'],
        pulumi.decodeString,
      ),
      customerSpeakerPort: pulumi.decodeOptionalInput(
        map['customerSpeakerPort'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tcpEstablished: pulumi.decodeOptionalInput(
        map['tcpEstablished'],
        pulumi.decodeBool,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
