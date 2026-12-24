// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableOptimizerConfigurationOrphanFileDeletionConfigurationIcebergConfiguration({
  /// Directory in which to look for files. You may choose a sub-directory rather than the top-level table location. Defaults to the table's location.
  final pulumi.Input<String?>? location,

  /// Number of days that orphan files should be retained before file deletion. Defaults to `3`.
  final pulumi.Input<int?>? orphanFileRetentionPeriodInDays,

  /// Interval in hours between retention job runs. Defaults to `24`.
  final pulumi.Input<int?>? runRateInHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'orphanFileRetentionPeriodInDays': ?orphanFileRetentionPeriodInDays,
      'runRateInHours': ?runRateInHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      orphanFileRetentionPeriodInDays: pulumi.decodeOptionalInput(
        map['orphanFileRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      runRateInHours: pulumi.decodeOptionalInput(
        map['runRateInHours'],
        pulumi.decodeInt,
      ),
    );
  }
}
