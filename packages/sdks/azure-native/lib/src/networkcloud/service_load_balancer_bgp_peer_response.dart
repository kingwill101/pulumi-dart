// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ServiceLoadBalancerBgpPeerResponse {
  /// The indicator of BFD enablement for this BgpPeer.
  final pulumi.Input<String?>? bfdEnabled;

  /// The indicator to enable multi-hop peering support.
  final pulumi.Input<String?>? bgpMultiHop;

  /// Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The requested BGP hold time value. This field uses ISO 8601 duration format, for example P1H.
  final pulumi.Input<String?>? holdTime;

  /// Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The requested BGP keepalive time value. This field uses ISO 8601 duration format, for example P1H.
  final pulumi.Input<String?>? keepAliveTime;

  /// The autonomous system number used for the local end of the BGP session.
  final pulumi.Input<double?>? myAsn;

  /// The name used to identify this BGP peer for association with a BGP advertisement.
  final pulumi.Input<String> name;

  /// The IPv4 or IPv6 address used to connect this BGP session.
  final pulumi.Input<String> peerAddress;

  /// The autonomous system number expected from the remote end of the BGP session.
  final pulumi.Input<double> peerAsn;

  /// The port used to connect this BGP session.
  final pulumi.Input<double?>? peerPort;

  /// Creates a new [ServiceLoadBalancerBgpPeerResponse].
  /// [bfdEnabled] The indicator of BFD enablement for this BgpPeer.
  /// [bgpMultiHop] The indicator to enable multi-hop peering support.
  /// [holdTime] Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The requested BGP hold time value. This field uses ISO 8601 duration format, for example P1H.
  /// [keepAliveTime] Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The requested BGP keepalive time value. This field uses ISO 8601 duration format, for example P1H.
  /// [myAsn] The autonomous system number used for the local end of the BGP session.
  /// [name] The name used to identify this BGP peer for association with a BGP advertisement.
  /// [peerAddress] The IPv4 or IPv6 address used to connect this BGP session.
  /// [peerAsn] The autonomous system number expected from the remote end of the BGP session.
  /// [peerPort] The port used to connect this BGP session.
  new({
    pulumi.Input<String?>? bfdEnabled,
    pulumi.Input<String?>? bgpMultiHop,
    this.holdTime,
    this.keepAliveTime,
    this.myAsn,
    required this.name,
    required this.peerAddress,
    required this.peerAsn,
    pulumi.Input<double?>? peerPort,
  }) : bfdEnabled = bfdEnabled ?? pulumi.Input.fromValue('False'),
       bgpMultiHop = bgpMultiHop ?? pulumi.Input.fromValue('False'),
       peerPort = peerPort ?? pulumi.Input.fromValue(179);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bfdEnabled': ?bfdEnabled,
      'bgpMultiHop': ?bgpMultiHop,
      'holdTime': ?holdTime,
      'keepAliveTime': ?keepAliveTime,
      'myAsn': ?myAsn,
      'name': name,
      'peerAddress': peerAddress,
      'peerAsn': peerAsn,
      'peerPort': ?peerPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bfdEnabled: pulumi.decodeOptionalInput(
        map['bfdEnabled'],
        pulumi.decodeString,
      ),
      bgpMultiHop: pulumi.decodeOptionalInput(
        map['bgpMultiHop'],
        pulumi.decodeString,
      ),
      holdTime: pulumi.decodeOptionalInput(
        map['holdTime'],
        pulumi.decodeString,
      ),
      keepAliveTime: pulumi.decodeOptionalInput(
        map['keepAliveTime'],
        pulumi.decodeString,
      ),
      myAsn: pulumi.decodeOptionalInput(map['myAsn'], pulumi.decodeNumber),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      peerAddress: pulumi.decodeInput(map['peerAddress'], pulumi.decodeString),
      peerAsn: pulumi.decodeInput(map['peerAsn'], pulumi.decodeNumber),
      peerPort: pulumi.decodeOptionalInput(
        map['peerPort'],
        pulumi.decodeNumber,
      ),
    );
  }
}
