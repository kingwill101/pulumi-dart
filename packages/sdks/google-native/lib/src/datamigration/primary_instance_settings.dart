// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_config.dart';

/// Settings for the cluster's primary instance
class const PrimaryInstanceSettings({
  /// Database flags to pass to AlloyDB when DMS is creating the AlloyDB cluster and instances. See the AlloyDB documentation for how these can be used.
  final pulumi.Input<Map<String, String>?>? databaseFlags,

  /// The ID of the AlloyDB primary instance. The ID must satisfy the regex expression "[a-z0-9-]+".
  required final pulumi.Input<String> id,

  /// Labels for the AlloyDB primary instance created by DMS. An object containing a list of 'key', 'value' pairs.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Configuration for the machines that host the underlying database engine.
  final pulumi.Input<MachineConfig?>? machineConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseFlags': ?databaseFlags,
      'id': id,
      'labels': ?labels,
      'machineConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MachineConfig,
            Map<String, dynamic>
          >(machineConfig, (value) => value.toMap()),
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
      machineConfig: pulumi.decodeOptionalObjectInput(
        map['machineConfig'],
        MachineConfig.fromMap,
      ),
    );
  }
}
