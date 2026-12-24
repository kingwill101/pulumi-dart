// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_configuration_properties_response.dart';

/// Configuration to be used to setup the management network.
class const ManagementNetworkConfigurationPropertiesResponse({
  /// VPN Configuration properties.
  required final pulumi.Input<VpnConfigurationPropertiesResponse>
  infrastructureVpnConfiguration,

  /// VPN Configuration properties.
  required final pulumi.Input<VpnConfigurationPropertiesResponse>
  workloadVpnConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infrastructureVpnConfiguration':
          pulumi.Input.mapInputValue<
            VpnConfigurationPropertiesResponse,
            Map<String, dynamic>
          >(infrastructureVpnConfiguration, (value) => value.toMap()),
      'workloadVpnConfiguration':
          pulumi.Input.mapInputValue<
            VpnConfigurationPropertiesResponse,
            Map<String, dynamic>
          >(workloadVpnConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infrastructureVpnConfiguration: pulumi.decodeObjectInput(
        map['infrastructureVpnConfiguration'],
        VpnConfigurationPropertiesResponse.fromMap,
      ),
      workloadVpnConfiguration: pulumi.decodeObjectInput(
        map['workloadVpnConfiguration'],
        VpnConfigurationPropertiesResponse.fromMap,
      ),
    );
  }
}
