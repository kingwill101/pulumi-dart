// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_data_catalog_maintenance_config_compaction.dart';
import 'r2_data_catalog_maintenance_config_snapshot_expiration.dart';

class const R2DataCatalogMaintenanceConfig({
  /// Configures compaction for catalog maintenance.
  final pulumi.Input<R2DataCatalogMaintenanceConfigCompaction?>? compaction,

  /// Scheduling interval between normal table maintenance runs.
  final pulumi.Input<String?>? interval,

  /// Configures snapshot expiration settings.
  final pulumi.Input<R2DataCatalogMaintenanceConfigSnapshotExpiration?>?
  snapshotExpiration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compaction':
          ?pulumi.Input.mapOptionalInputValue<
            R2DataCatalogMaintenanceConfigCompaction,
            Map<String, dynamic>
          >(compaction, (value) => value.toMap()),
      'interval': ?interval,
      'snapshotExpiration':
          ?pulumi.Input.mapOptionalInputValue<
            R2DataCatalogMaintenanceConfigSnapshotExpiration,
            Map<String, dynamic>
          >(snapshotExpiration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compaction: pulumi.decodeOptionalObjectInput(
        map['compaction'],
        R2DataCatalogMaintenanceConfigCompaction.fromMap,
      ),
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      snapshotExpiration: pulumi.decodeOptionalObjectInput(
        map['snapshotExpiration'],
        R2DataCatalogMaintenanceConfigSnapshotExpiration.fromMap,
      ),
    );
  }
}
