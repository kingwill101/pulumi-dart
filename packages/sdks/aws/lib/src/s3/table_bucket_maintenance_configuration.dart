// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_bucket_maintenance_configuration_iceberg_unreferenced_file_removal.dart';

class const TableBucketMaintenanceConfiguration({
  /// Iceberg unreferenced file removal settings for the table bucket. See `icebergUnreferencedFileRemoval` below.
  required final pulumi.Input<
    TableBucketMaintenanceConfigurationIcebergUnreferencedFileRemoval
  >
  icebergUnreferencedFileRemoval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'icebergUnreferencedFileRemoval':
          pulumi.Input.mapInputValue<
            TableBucketMaintenanceConfigurationIcebergUnreferencedFileRemoval,
            Map<String, dynamic>
          >(icebergUnreferencedFileRemoval, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      icebergUnreferencedFileRemoval: pulumi.decodeObjectInput(
        map['icebergUnreferencedFileRemoval'],
        TableBucketMaintenanceConfigurationIcebergUnreferencedFileRemoval
            .fromMap,
      ),
    );
  }
}
