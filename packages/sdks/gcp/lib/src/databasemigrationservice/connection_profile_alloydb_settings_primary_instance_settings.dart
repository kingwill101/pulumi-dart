// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_alloydb_settings_primary_instance_settings_machine_config.dart';

class const ConnectionProfileAlloydbSettingsPrimaryInstanceSettings({
  /// Database flags to pass to AlloyDB when DMS is creating the AlloyDB cluster and instances. See the AlloyDB documentation for how these can be used.
  final pulumi.Input<Map<String, String>?>? databaseFlags,

  /// The database username.
  required final pulumi.Input<String> id,

  /// Labels for the AlloyDB primary instance created by DMS.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Configuration for the machines that host the underlying database engine.
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionProfileAlloydbSettingsPrimaryInstanceSettingsMachineConfig
  >
  machineConfig,

  /// (Output)
  /// Output only. The private IP address for the Instance. This is the connection endpoint for an end-user application.
  final pulumi.Input<String?>? privateIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseFlags': ?databaseFlags,
      'id': id,
      'labels': ?labels,
      'machineConfig':
          pulumi.Input.mapInputValue<
            ConnectionProfileAlloydbSettingsPrimaryInstanceSettingsMachineConfig,
            Map<String, dynamic>
          >(machineConfig, (value) => value.toMap()),
      'privateIp': ?privateIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseFlags: pulumi.decodeOptionalInput(
        map['databaseFlags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineConfig: pulumi.decodeObjectInput(
        map['machineConfig'],
        ConnectionProfileAlloydbSettingsPrimaryInstanceSettingsMachineConfig
            .fromMap,
      ),
      privateIp: pulumi.decodeOptionalInput(
        map['privateIp'],
        pulumi.decodeString,
      ),
    );
  }
}
