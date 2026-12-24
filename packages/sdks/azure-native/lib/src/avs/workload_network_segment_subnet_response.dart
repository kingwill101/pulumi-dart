// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subnet configuration for segment
class const WorkloadNetworkSegmentSubnetResponse({
  /// DHCP Range assigned for subnet.
  final pulumi.Input<List<String>?>? dhcpRanges,

  /// Gateway address.
  final pulumi.Input<String?>? gatewayAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpRanges': ?dhcpRanges,
      'gatewayAddress': ?gatewayAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpRanges: pulumi.decodeOptionalInput(
        map['dhcpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gatewayAddress: pulumi.decodeOptionalInput(
        map['gatewayAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
