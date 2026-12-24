// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryRecentlyFailedRunExecutionStat({
  /// Bytes metered for a single scheduled query run.
  final pulumi.Input<int?>? bytesMetered,

  /// Bytes scanned for a single scheduled query run.
  final pulumi.Input<int?>? cumulativeBytesScanned,

  /// Data writes metered for records ingested in a single scheduled query run.
  final pulumi.Input<int?>? dataWrites,

  /// Total time, measured in milliseconds, that was needed for the scheduled query run to complete.
  final pulumi.Input<int?>? executionTimeInMillis,

  /// Number of rows present in the output from running a query before ingestion to destination data source.
  final pulumi.Input<int?>? queryResultRows,

  /// Number of records ingested for a single scheduled query run.
  final pulumi.Input<int?>? recordsIngested,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bytesMetered': ?bytesMetered,
      'cumulativeBytesScanned': ?cumulativeBytesScanned,
      'dataWrites': ?dataWrites,
      'executionTimeInMillis': ?executionTimeInMillis,
      'queryResultRows': ?queryResultRows,
      'recordsIngested': ?recordsIngested,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytesMetered: pulumi.decodeOptionalInput(
        map['bytesMetered'],
        pulumi.decodeInt,
      ),
      cumulativeBytesScanned: pulumi.decodeOptionalInput(
        map['cumulativeBytesScanned'],
        pulumi.decodeInt,
      ),
      dataWrites: pulumi.decodeOptionalInput(
        map['dataWrites'],
        pulumi.decodeInt,
      ),
      executionTimeInMillis: pulumi.decodeOptionalInput(
        map['executionTimeInMillis'],
        pulumi.decodeInt,
      ),
      queryResultRows: pulumi.decodeOptionalInput(
        map['queryResultRows'],
        pulumi.decodeInt,
      ),
      recordsIngested: pulumi.decodeOptionalInput(
        map['recordsIngested'],
        pulumi.decodeInt,
      ),
    );
  }
}
