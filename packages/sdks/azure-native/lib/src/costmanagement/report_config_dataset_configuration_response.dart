// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration of dataset in the report.
class const ReportConfigDatasetConfigurationResponse({
  /// Array of column names to be included in the report. Any valid report column name is allowed. If not provided, then report includes all columns.
  final pulumi.Input<List<String>?>? columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'columns': ?columns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
