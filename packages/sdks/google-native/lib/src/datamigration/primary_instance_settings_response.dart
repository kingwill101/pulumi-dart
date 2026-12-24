// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_config_response.dart';

/// Settings for the cluster's primary instance
class const PrimaryInstanceSettingsResponse({
  /// Database flags to pass to AlloyDB when DMS is creating the AlloyDB cluster and instances. See the AlloyDB documentation for how these can be used.
  required final pulumi.Input<Map<String, String>> databaseFlags,

  /// Labels for the AlloyDB primary instance created by DMS. An object containing a list of 'key', 'value' pairs.
  required final pulumi.Input<Map<String, String>> labels,

  /// Configuration for the machines that host the underlying database engine.
  required final pulumi.Input<MachineConfigResponse> machineConfig,

  /// The private IP address for the Instance. This is the connection endpoint for an end-user application.
  required final pulumi.Input<String> privateIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseFlags': databaseFlags,
      'labels': labels,
      'machineConfig':
          pulumi.Input.mapInputValue<
            MachineConfigResponse,
            Map<String, dynamic>
          >(machineConfig, (value) => value.toMap()),
      'privateIp': privateIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseFlags: pulumi.decodeInput(
        map['databaseFlags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineConfig: pulumi.decodeObjectInput(
        map['machineConfig'],
        MachineConfigResponse.fromMap,
      ),
      privateIp: pulumi.decodeInput(map['privateIp'], pulumi.decodeString),
    );
  }
}
