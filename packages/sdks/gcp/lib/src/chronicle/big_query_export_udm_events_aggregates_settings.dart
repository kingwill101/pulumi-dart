// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BigQueryExportUdmEventsAggregatesSettings({
  /// (Output)
  /// The data freshness of the given export which represents the time bucket at
  /// which the latest event was exported.
  final pulumi.Input<String?>? dataFreshnessTime,

  /// (Output)
  /// The stored data volume of all the exports.
  final pulumi.Input<String?>? dataVolume,

  /// Whether the data source is enabled for export.
  required final pulumi.Input<bool> enabled,

  /// (Output)
  /// The latest export job state.
  final pulumi.Input<String?>? latestExportJobState,

  /// The retention period for the data source in days.
  required final pulumi.Input<int> retentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFreshnessTime': ?dataFreshnessTime,
      'dataVolume': ?dataVolume,
      'enabled': enabled,
      'latestExportJobState': ?latestExportJobState,
      'retentionDays': retentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFreshnessTime: pulumi.decodeOptionalInput(
        map['dataFreshnessTime'],
        pulumi.decodeString,
      ),
      dataVolume: pulumi.decodeOptionalInput(
        map['dataVolume'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      latestExportJobState: pulumi.decodeOptionalInput(
        map['latestExportJobState'],
        pulumi.decodeString,
      ),
      retentionDays: pulumi.decodeInput(map['retentionDays'], pulumi.decodeInt),
    );
  }
}
