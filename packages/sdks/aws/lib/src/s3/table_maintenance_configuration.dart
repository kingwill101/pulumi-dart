// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_maintenance_configuration_iceberg_compaction.dart';
import 'table_maintenance_configuration_iceberg_snapshot_management.dart';

class const TableMaintenanceConfiguration({
  /// Single Iceberg compaction settings object. See `icebergCompaction` below.
  required final pulumi.Input<TableMaintenanceConfigurationIcebergCompaction>
  icebergCompaction,

  /// Single Iceberg snapshot management settings object. See `icebergSnapshotManagement` below.
  required final pulumi.Input<
    TableMaintenanceConfigurationIcebergSnapshotManagement
  >
  icebergSnapshotManagement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'icebergCompaction':
          pulumi.Input.mapInputValue<
            TableMaintenanceConfigurationIcebergCompaction,
            Map<String, dynamic>
          >(icebergCompaction, (value) => value.toMap()),
      'icebergSnapshotManagement':
          pulumi.Input.mapInputValue<
            TableMaintenanceConfigurationIcebergSnapshotManagement,
            Map<String, dynamic>
          >(icebergSnapshotManagement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      icebergCompaction: pulumi.decodeObjectInput(
        map['icebergCompaction'],
        TableMaintenanceConfigurationIcebergCompaction.fromMap,
      ),
      icebergSnapshotManagement: pulumi.decodeObjectInput(
        map['icebergSnapshotManagement'],
        TableMaintenanceConfigurationIcebergSnapshotManagement.fromMap,
      ),
    );
  }
}
