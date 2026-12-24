// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataTableColumnInfo({
  /// Column Index. 0,1,2...
  required final pulumi.Input<int> columnIndex,

  /// Column type can be STRING, CIDR (Ex- 10.1.1.0/24), REGEX
  /// Possible values:
  /// STRING
  /// REGEX
  /// CIDR
  /// NUMBER
  /// Possible values are: `STRING`, `REGEX`, `CIDR`, `NUMBER`.
  final pulumi.Input<String?>? columnType,

  /// Whether to include this column in the calculation of the row ID.
  /// If no columns have keyColumn = true, all columns will be included in the
  /// calculation of the row ID.
  final pulumi.Input<bool?>? keyColumn,

  /// Entity proto field path that the column is mapped to
  final pulumi.Input<String?>? mappedColumnPath,

  /// Original column name of the Data Table (present in the CSV header in case
  /// of creation of data tables using file uploads). It must satisfy the
  /// following requirements:
  /// - Starts with letter.
  /// - Contains only letters, numbers and underscore.
  /// - Must be unique and has length &lt; 256
  required final pulumi.Input<String> originalColumn,

  /// Whether the column is a repeated values column.
  final pulumi.Input<bool?>? repeatedValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnIndex': columnIndex,
      'columnType': ?columnType,
      'keyColumn': ?keyColumn,
      'mappedColumnPath': ?mappedColumnPath,
      'originalColumn': originalColumn,
      'repeatedValues': ?repeatedValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnIndex: pulumi.decodeInput(map['columnIndex'], pulumi.decodeInt),
      columnType: pulumi.decodeOptionalInput(
        map['columnType'],
        pulumi.decodeString,
      ),
      keyColumn: pulumi.decodeOptionalInput(
        map['keyColumn'],
        pulumi.decodeBool,
      ),
      mappedColumnPath: pulumi.decodeOptionalInput(
        map['mappedColumnPath'],
        pulumi.decodeString,
      ),
      originalColumn: pulumi.decodeInput(
        map['originalColumn'],
        pulumi.decodeString,
      ),
      repeatedValues: pulumi.decodeOptionalInput(
        map['repeatedValues'],
        pulumi.decodeBool,
      ),
    );
  }
}
