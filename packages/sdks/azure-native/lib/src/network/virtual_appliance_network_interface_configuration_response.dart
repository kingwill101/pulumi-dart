// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_appliance_network_interface_configuration_properties_response.dart';

/// Represents a single NIC configuration.
class const VirtualApplianceNetworkInterfaceConfigurationResponse({
  /// NIC type. This should be either PublicNic or PrivateNic.
  final pulumi.Input<String?>? nicType,

  /// Represents a single NIC configuration properties.
  final pulumi.Input<
    VirtualApplianceNetworkInterfaceConfigurationPropertiesResponse?
  >?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nicType': ?nicType,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualApplianceNetworkInterfaceConfigurationPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nicType: pulumi.decodeOptionalInput(map['nicType'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualApplianceNetworkInterfaceConfigurationPropertiesResponse.fromMap,
      ),
    );
  }
}
