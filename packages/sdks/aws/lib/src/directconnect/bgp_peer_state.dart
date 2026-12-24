// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BgpPeer resources.
class const BgpPeerState({
  /// The address family for the BGP peer. `ipv4 ` or `ipv6`.
  final pulumi.Input<String?>? addressFamily,

  /// The IPv4 CIDR address to use to send traffic to Amazon.
  /// Required for IPv4 BGP peers on public virtual interfaces.
  final pulumi.Input<String?>? amazonAddress,

  /// The Direct Connect endpoint on which the BGP peer terminates.
  final pulumi.Input<String?>? awsDevice,

  /// BGP autonomous system number as an integer between `1` and `2147483646`. For larger values, use `bgpAsnLong`. Exactly one of `bgpAsn` or `bgpAsnLong` must be specified.
  final pulumi.Input<int?>? bgpAsn,

  /// BGP autonomous system number as an asplain decimal string between `1` and `4294967294`. This argument also accepts values in the `bgpAsn` range. Exactly one of `bgpAsn` or `bgpAsnLong` must be specified.
  final pulumi.Input<String?>? bgpAsnLong,

  /// The authentication key for BGP configuration.
  final pulumi.Input<String?>? bgpAuthKey,

  /// The ID of the BGP peer.
  final pulumi.Input<String?>? bgpPeerId,

  /// The Up/Down state of the BGP peer.
  final pulumi.Input<String?>? bgpStatus,

  /// The IPv4 CIDR destination address to which Amazon should send traffic.
  /// Required for IPv4 BGP peers on public virtual interfaces.
  final pulumi.Input<String?>? customerAddress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the Direct Connect virtual interface on which to create the BGP peer.
  final pulumi.Input<String?>? virtualInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamily': ?addressFamily,
      'amazonAddress': ?amazonAddress,
      'awsDevice': ?awsDevice,
      'bgpAsn': ?bgpAsn,
      'bgpAsnLong': ?bgpAsnLong,
      'bgpAuthKey': ?bgpAuthKey,
      'bgpPeerId': ?bgpPeerId,
      'bgpStatus': ?bgpStatus,
      'customerAddress': ?customerAddress,
      'region': ?region,
      'virtualInterfaceId': ?virtualInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeOptionalInput(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      amazonAddress: pulumi.decodeOptionalInput(
        map['amazonAddress'],
        pulumi.decodeString,
      ),
      awsDevice: pulumi.decodeOptionalInput(
        map['awsDevice'],
        pulumi.decodeString,
      ),
      bgpAsn: pulumi.decodeOptionalInput(map['bgpAsn'], pulumi.decodeInt),
      bgpAsnLong: pulumi.decodeOptionalInput(
        map['bgpAsnLong'],
        pulumi.decodeString,
      ),
      bgpAuthKey: pulumi.decodeOptionalInput(
        map['bgpAuthKey'],
        pulumi.decodeString,
      ),
      bgpPeerId: pulumi.decodeOptionalInput(
        map['bgpPeerId'],
        pulumi.decodeString,
      ),
      bgpStatus: pulumi.decodeOptionalInput(
        map['bgpStatus'],
        pulumi.decodeString,
      ),
      customerAddress: pulumi.decodeOptionalInput(
        map['customerAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      virtualInterfaceId: pulumi.decodeOptionalInput(
        map['virtualInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
