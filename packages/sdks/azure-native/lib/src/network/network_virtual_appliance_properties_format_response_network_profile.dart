// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_appliance_network_interface_configuration_response.dart';

/// Network Profile containing configurations for Public and Private NIC.
class const NetworkVirtualAppliancePropertiesFormatResponseNetworkProfile({
  final pulumi.Input<
    List<VirtualApplianceNetworkInterfaceConfigurationResponse>?
  >?
  networkInterfaceConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaceConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualApplianceNetworkInterfaceConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaceConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualApplianceNetworkInterfaceConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaceConfigurations: pulumi.decodeOptionalInput(
        map['networkInterfaceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualApplianceNetworkInterfaceConfigurationResponse.fromMap,
        ),
      ),
    );
  }
}
