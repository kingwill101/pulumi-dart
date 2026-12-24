// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClassifierCsvClassifier({
  /// Enables the processing of files that contain only one column.
  final pulumi.Input<bool?>? allowSingleColumn,

  /// Whether the CSV file contains a header. This can be one of "ABSENT", "PRESENT", or "UNKNOWN".
  final pulumi.Input<String?>? containsHeader,

  /// Enables the custom datatype to be configured.
  final pulumi.Input<bool?>? customDatatypeConfigured,

  /// List of supported custom datatypes. Valid values are `BINARY`, `BOOLEAN`, `DATE`, `DECIMAL`, `DOUBLE`, `FLOAT`, `INT`, `LONG`, `SHORT`, `STRING`, `TIMESTAMP`.
  final pulumi.Input<List<String>?>? customDatatypes,

  /// Delimiter used in the CSV to separate columns.
  final pulumi.Input<String?>? delimiter,

  /// Whether to trim column values.
  final pulumi.Input<bool?>? disableValueTrimming,

  /// List of strings representing column names.
  final pulumi.Input<List<String>?>? headers,

  /// Custom symbol to denote what combines content into a single column value. It must be different from the column delimiter.
  final pulumi.Input<String?>? quoteSymbol,

  /// SerDe for processing CSV. Valid values are `OpenCSVSerDe`, `LazySimpleSerDe`, `None`.
  final pulumi.Input<String?>? serde,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowSingleColumn': ?allowSingleColumn,
      'containsHeader': ?containsHeader,
      'customDatatypeConfigured': ?customDatatypeConfigured,
      'customDatatypes': ?customDatatypes,
      'delimiter': ?delimiter,
      'disableValueTrimming': ?disableValueTrimming,
      'headers': ?headers,
      'quoteSymbol': ?quoteSymbol,
      'serde': ?serde,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowSingleColumn: pulumi.decodeOptionalInput(
        map['allowSingleColumn'],
        pulumi.decodeBool,
      ),
      containsHeader: pulumi.decodeOptionalInput(
        map['containsHeader'],
        pulumi.decodeString,
      ),
      customDatatypeConfigured: pulumi.decodeOptionalInput(
        map['customDatatypeConfigured'],
        pulumi.decodeBool,
      ),
      customDatatypes: pulumi.decodeOptionalInput(
        map['customDatatypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      disableValueTrimming: pulumi.decodeOptionalInput(
        map['disableValueTrimming'],
        pulumi.decodeBool,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      quoteSymbol: pulumi.decodeOptionalInput(
        map['quoteSymbol'],
        pulumi.decodeString,
      ),
      serde: pulumi.decodeOptionalInput(map['serde'], pulumi.decodeString),
    );
  }
}
