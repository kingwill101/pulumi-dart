// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_maintenance_configuration_iceberg_compaction_settings.dart';

class const TableMaintenanceConfigurationIcebergCompaction({
  /// Settings object for compaction. See `iceberg_compaction.settings` below.
  required final pulumi.Input<
    TableMaintenanceConfigurationIcebergCompactionSettings
  >
  settings,

  /// Whether the configuration is enabled. Valid values are `enabled` and `disabled`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'settings':
          pulumi.Input.mapInputValue<
            TableMaintenanceConfigurationIcebergCompactionSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settings: pulumi.decodeObjectInput(
        map['settings'],
        TableMaintenanceConfigurationIcebergCompactionSettings.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
