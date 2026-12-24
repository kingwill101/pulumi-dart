// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_maintenance_configuration_iceberg_snapshot_management_settings.dart';

class const TableMaintenanceConfigurationIcebergSnapshotManagement({
  /// Settings object for snapshot management. See `iceberg_snapshot_management.settings` below.
  required final pulumi.Input<
    TableMaintenanceConfigurationIcebergSnapshotManagementSettings
  >
  settings,

  /// Whether the configuration is enabled. Valid values are `enabled` and `disabled`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'settings':
          pulumi.Input.mapInputValue<
            TableMaintenanceConfigurationIcebergSnapshotManagementSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settings: pulumi.decodeObjectInput(
        map['settings'],
        TableMaintenanceConfigurationIcebergSnapshotManagementSettings.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
