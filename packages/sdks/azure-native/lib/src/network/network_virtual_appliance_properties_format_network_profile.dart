// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_appliance_network_interface_configuration.dart';

/// Network Profile containing configurations for Public and Private NIC.
class const NetworkVirtualAppliancePropertiesFormatNetworkProfile({
  final pulumi.Input<List<VirtualApplianceNetworkInterfaceConfiguration>?>?
  networkInterfaceConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaceConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualApplianceNetworkInterfaceConfiguration>,
            List<Map<String, dynamic>>
          >(
            networkInterfaceConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualApplianceNetworkInterfaceConfiguration,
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
          VirtualApplianceNetworkInterfaceConfiguration.fromMap,
        ),
      ),
    );
  }
}
