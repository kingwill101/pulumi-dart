// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_data_catalog_maintenance_config_compaction.dart';
import 'get_r2_data_catalog_maintenance_config_snapshot_expiration.dart';

class const GetR2DataCatalogMaintenanceConfig({
  /// Configures compaction for catalog maintenance.
  required final pulumi.Input<GetR2DataCatalogMaintenanceConfigCompaction>
  compaction,

  /// Scheduling interval between normal table maintenance runs.
  required final pulumi.Input<String> interval,

  /// Configures snapshot expiration settings.
  required final pulumi.Input<
    GetR2DataCatalogMaintenanceConfigSnapshotExpiration
  >
  snapshotExpiration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compaction':
          pulumi.Input.mapInputValue<
            GetR2DataCatalogMaintenanceConfigCompaction,
            Map<String, dynamic>
          >(compaction, (value) => value.toMap()),
      'interval': interval,
      'snapshotExpiration':
          pulumi.Input.mapInputValue<
            GetR2DataCatalogMaintenanceConfigSnapshotExpiration,
            Map<String, dynamic>
          >(snapshotExpiration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compaction: pulumi.decodeObjectInput(
        map['compaction'],
        GetR2DataCatalogMaintenanceConfigCompaction.fromMap,
      ),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      snapshotExpiration: pulumi.decodeObjectInput(
        map['snapshotExpiration'],
        GetR2DataCatalogMaintenanceConfigSnapshotExpiration.fromMap,
      ),
    );
  }
}
