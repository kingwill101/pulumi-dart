// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualHubConnectionRoutingStaticVnetRoute({
  /// A list of CIDR Ranges which should be used as Address Prefixes.
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// The name which should be used for this Static Route.
  final pulumi.Input<String?>? name,

  /// The IP Address which should be used for the Next Hop.
  final pulumi.Input<String?>? nextHopIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'name': ?name,
      'nextHopIpAddress': ?nextHopIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextHopIpAddress: pulumi.decodeOptionalInput(
        map['nextHopIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
