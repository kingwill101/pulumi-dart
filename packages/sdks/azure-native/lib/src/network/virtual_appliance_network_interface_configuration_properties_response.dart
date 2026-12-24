// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_appliance_ipconfiguration_response.dart';

/// Represents a single NIC configuration properties.
class const VirtualApplianceNetworkInterfaceConfigurationPropertiesResponse({
  final pulumi.Input<List<VirtualApplianceIPConfigurationResponse>?>?
  ipConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualApplianceIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualApplianceIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualApplianceIPConfigurationResponse.fromMap,
        ),
      ),
    );
  }
}
