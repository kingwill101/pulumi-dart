// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableOptimizerConfigurationRetentionConfigurationIcebergConfiguration({
  /// If set to `false`, snapshots are only deleted from table metadata, and the underlying data and metadata files are not deleted. Defaults to `false`.
  final pulumi.Input<bool?>? cleanExpiredFiles,

  /// Number of Iceberg snapshots to retain within the retention period. Defaults to `1` or the corresponding Iceberg table configuration field if it exists.
  final pulumi.Input<int?>? numberOfSnapshotsToRetain,

  /// Interval in hours between retention job runs. Defaults to `24`.
  final pulumi.Input<int?>? runRateInHours,

  /// Number of days to retain the Iceberg snapshots. Defaults to `5`, or the corresponding Iceberg table configuration field if it exists.
  final pulumi.Input<int?>? snapshotRetentionPeriodInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanExpiredFiles': ?cleanExpiredFiles,
      'numberOfSnapshotsToRetain': ?numberOfSnapshotsToRetain,
      'runRateInHours': ?runRateInHours,
      'snapshotRetentionPeriodInDays': ?snapshotRetentionPeriodInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanExpiredFiles: pulumi.decodeOptionalInput(
        map['cleanExpiredFiles'],
        pulumi.decodeBool,
      ),
      numberOfSnapshotsToRetain: pulumi.decodeOptionalInput(
        map['numberOfSnapshotsToRetain'],
        pulumi.decodeInt,
      ),
      runRateInHours: pulumi.decodeOptionalInput(
        map['runRateInHours'],
        pulumi.decodeInt,
      ),
      snapshotRetentionPeriodInDays: pulumi.decodeOptionalInput(
        map['snapshotRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
