// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Route is associated with a subnet.
class const VirtualNetworkPropertiesResponseRoutes({
  /// AddressPrefix - The destination CIDR to which the route applies.
  final pulumi.Input<String?>? addressPrefix,

  /// Name - name of the subnet
  final pulumi.Input<String?>? name,

  /// NextHopIPAddress - The IP address packets should be forwarded to. Next hop values are only allowed in routes where the next hop type is VirtualAppliance.
  final pulumi.Input<String?>? nextHopIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'name': ?name,
      'nextHopIpAddress': ?nextHopIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextHopIpAddress: pulumi.decodeOptionalInput(
        map['nextHopIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
