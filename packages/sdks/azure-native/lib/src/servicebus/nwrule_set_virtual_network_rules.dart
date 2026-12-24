// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet.dart';

/// Description of VirtualNetworkRules - NetworkRules resource.
class const NWRuleSetVirtualNetworkRules({
  /// Value that indicates whether to ignore missing VNet Service Endpoint
  final pulumi.Input<bool?>? ignoreMissingVnetServiceEndpoint,

  /// Subnet properties
  final pulumi.Input<Subnet?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreMissingVnetServiceEndpoint': ?ignoreMissingVnetServiceEndpoint,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<Subnet, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreMissingVnetServiceEndpoint: pulumi.decodeOptionalInput(
        map['ignoreMissingVnetServiceEndpoint'],
        pulumi.decodeBool,
      ),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
    );
  }
}
