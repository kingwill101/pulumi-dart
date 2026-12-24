// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_appliance_network_interface_configuration_properties.dart';

/// Represents a single NIC configuration.
class const VirtualApplianceNetworkInterfaceConfiguration({
  /// NIC type. This should be either PublicNic or PrivateNic.
  final pulumi.Input<dynamic>? nicType,

  /// Represents a single NIC configuration properties.
  final pulumi.Input<VirtualApplianceNetworkInterfaceConfigurationProperties?>?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nicType': ?nicType,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualApplianceNetworkInterfaceConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nicType: pulumi.decodeOptionalInput(map['nicType'], (value) => value),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualApplianceNetworkInterfaceConfigurationProperties.fromMap,
      ),
    );
  }
}
