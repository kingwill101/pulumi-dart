// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsReportConfigCsvOptions({
  /// The delimiter used to separate the fields in the inventory report CSV file.
  final pulumi.Input<String?>? delimiter,

  /// The boolean that indicates whether or not headers are included in the inventory report CSV file.
  final pulumi.Input<bool?>? headerRequired,

  /// The character used to separate the records in the inventory report CSV file.
  final pulumi.Input<String?>? recordSeparator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delimiter': ?delimiter,
      'headerRequired': ?headerRequired,
      'recordSeparator': ?recordSeparator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      headerRequired: pulumi.decodeOptionalInput(
        map['headerRequired'],
        pulumi.decodeBool,
      ),
      recordSeparator: pulumi.decodeOptionalInput(
        map['recordSeparator'],
        pulumi.decodeString,
      ),
    );
  }
}
