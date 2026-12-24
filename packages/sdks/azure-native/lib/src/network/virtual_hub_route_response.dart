// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VirtualHub route.
class const VirtualHubRouteResponse({
  /// List of all addressPrefixes.
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// NextHop ip address.
  final pulumi.Input<String?>? nextHopIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'nextHopIpAddress': ?nextHopIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nextHopIpAddress: pulumi.decodeOptionalInput(
        map['nextHopIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
