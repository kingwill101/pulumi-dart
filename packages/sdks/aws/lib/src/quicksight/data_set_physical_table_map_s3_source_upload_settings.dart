// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetPhysicalTableMapS3SourceUploadSettings({
  /// Whether the file has a header row, or the files each have a header row.
  final pulumi.Input<bool?>? containsHeader,

  /// Delimiter between values in the file.
  final pulumi.Input<String?>? delimiter,

  /// File format. Valid values are `CSV`, `TSV`, `CLF`, `ELF`, `XLSX`, and `JSON`.
  final pulumi.Input<String?>? format,

  /// Row number to start reading data from.
  final pulumi.Input<int?>? startFromRow,

  /// Text qualifier. Valid values are `DOUBLE_QUOTE` and `SINGLE_QUOTE`.
  final pulumi.Input<String?>? textQualifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containsHeader': ?containsHeader,
      'delimiter': ?delimiter,
      'format': ?format,
      'startFromRow': ?startFromRow,
      'textQualifier': ?textQualifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containsHeader: pulumi.decodeOptionalInput(
        map['containsHeader'],
        pulumi.decodeBool,
      ),
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      startFromRow: pulumi.decodeOptionalInput(
        map['startFromRow'],
        pulumi.decodeInt,
      ),
      textQualifier: pulumi.decodeOptionalInput(
        map['textQualifier'],
        pulumi.decodeString,
      ),
    );
  }
}
