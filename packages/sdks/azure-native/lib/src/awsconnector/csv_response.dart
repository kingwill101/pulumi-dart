// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Csv
class const CsvResponse({
  /// The delimiter used for separating items in the CSV file being imported.
  final pulumi.Input<String?>? delimiter,

  /// List of the headers used to specify a common header for all source CSV files being imported. If this field is specified then the first line of each CSV file is treated as data instead of the header. If this field is not specified the the first line of each CSV file is treated as the header.
  final pulumi.Input<List<String>?>? headerList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delimiter': ?delimiter,
      'headerList': ?headerList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      headerList: pulumi.decodeOptionalInput(
        map['headerList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
