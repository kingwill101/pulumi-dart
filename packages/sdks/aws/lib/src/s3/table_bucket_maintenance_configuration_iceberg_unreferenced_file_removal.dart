// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_bucket_maintenance_configuration_iceberg_unreferenced_file_removal_settings.dart';

class const TableBucketMaintenanceConfigurationIcebergUnreferencedFileRemoval({
  /// Settings object for unreferenced file removal. See `iceberg_unreferenced_file_removal.settings` below.
  required final pulumi.Input<
    TableBucketMaintenanceConfigurationIcebergUnreferencedFileRemovalSettings
  >
  settings,

  /// Whether the configuration is enabled. Valid values are `enabled` and `disabled`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'settings':
          pulumi.Input.mapInputValue<
            TableBucketMaintenanceConfigurationIcebergUnreferencedFileRemovalSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settings: pulumi.decodeObjectInput(
        map['settings'],
        TableBucketMaintenanceConfigurationIcebergUnreferencedFileRemovalSettings
            .fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
