// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The export dataset configuration. Allows columns to be selected for the export. If not provided then the export will include all available columns.
class const ExportDatasetConfigurationResponse({
  /// Array of column names to be included in the export. If not provided then the export will include all available columns. The available columns can vary by customer channel (see examples).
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
