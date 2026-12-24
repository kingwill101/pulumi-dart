// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_ipconfiguration_response.dart';

/// Application gateway backendhealth http settings.
class const ApplicationGatewayBackendHealthServerResponse({
  /// IP address or FQDN of backend server.
  final pulumi.Input<String?>? address,

  /// Health of backend server.
  final pulumi.Input<String?>? health,

  /// Health Probe Log.
  final pulumi.Input<String?>? healthProbeLog,

  /// Reference to IP configuration of backend server.
  final pulumi.Input<NetworkInterfaceIPConfigurationResponse?>? ipConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'health': ?health,
      'healthProbeLog': ?healthProbeLog,
      'ipConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceIPConfigurationResponse,
            Map<String, dynamic>
          >(ipConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      health: pulumi.decodeOptionalInput(map['health'], pulumi.decodeString),
      healthProbeLog: pulumi.decodeOptionalInput(
        map['healthProbeLog'],
        pulumi.decodeString,
      ),
      ipConfiguration: pulumi.decodeOptionalObjectInput(
        map['ipConfiguration'],
        NetworkInterfaceIPConfigurationResponse.fromMap,
      ),
    );
  }
}
