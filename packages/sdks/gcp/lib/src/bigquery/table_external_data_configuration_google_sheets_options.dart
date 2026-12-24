// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableExternalDataConfigurationGoogleSheetsOptions({
  /// Range of a sheet to query from. Only used when
  /// non-empty. At least one of `range` or `skipLeadingRows` must be set.
  /// Typical format: "sheet_name!top_left_cell_id:bottom_right_cell_id"
  /// For example: "sheet1!A1:B20"
  final pulumi.Input<String?>? range,

  /// The number of rows at the top of the sheet
  /// that BigQuery will skip when reading the data. At least one of `range` or
  /// `skipLeadingRows` must be set.
  final pulumi.Input<int?>? skipLeadingRows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'range': ?range,
      'skipLeadingRows': ?skipLeadingRows,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      range: pulumi.decodeOptionalInput(map['range'], pulumi.decodeString),
      skipLeadingRows: pulumi.decodeOptionalInput(
        map['skipLeadingRows'],
        pulumi.decodeInt,
      ),
    );
  }
}
