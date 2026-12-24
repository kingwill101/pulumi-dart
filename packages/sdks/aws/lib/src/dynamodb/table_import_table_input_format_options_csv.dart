// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableImportTableInputFormatOptionsCsv({
  /// The delimiter used for separating items in the CSV file being imported.
  final pulumi.Input<String?>? delimiter,

  /// List of the headers used to specify a common header for all source CSV files being imported.
  final pulumi.Input<List<String>?>? headerLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delimiter': ?delimiter,
      'headerLists': ?headerLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      headerLists: pulumi.decodeOptionalInput(
        map['headerLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
