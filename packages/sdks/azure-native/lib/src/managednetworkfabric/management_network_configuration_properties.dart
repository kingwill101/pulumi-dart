// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_configuration_properties.dart';

/// Configuration to be used to setup the management network.
class const ManagementNetworkConfigurationProperties({
  /// VPN Configuration properties.
  required final pulumi.Input<VpnConfigurationProperties>
  infrastructureVpnConfiguration,

  /// VPN Configuration properties.
  required final pulumi.Input<VpnConfigurationProperties>
  workloadVpnConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infrastructureVpnConfiguration':
          pulumi.Input.mapInputValue<
            VpnConfigurationProperties,
            Map<String, dynamic>
          >(infrastructureVpnConfiguration, (value) => value.toMap()),
      'workloadVpnConfiguration':
          pulumi.Input.mapInputValue<
            VpnConfigurationProperties,
            Map<String, dynamic>
          >(workloadVpnConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infrastructureVpnConfiguration: pulumi.decodeObjectInput(
        map['infrastructureVpnConfiguration'],
        VpnConfigurationProperties.fromMap,
      ),
      workloadVpnConfiguration: pulumi.decodeObjectInput(
        map['workloadVpnConfiguration'],
        VpnConfigurationProperties.fromMap,
      ),
    );
  }
}
