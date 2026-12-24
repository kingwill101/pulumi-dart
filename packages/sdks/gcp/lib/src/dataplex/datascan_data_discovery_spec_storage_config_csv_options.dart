// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataDiscoverySpecStorageConfigCsvOptions({
  /// The delimiter that is used to separate values. The default is `,` (comma).
  final pulumi.Input<String?>? delimiter,

  /// The character encoding of the data. The default is UTF-8.
  final pulumi.Input<String?>? encoding,

  /// The number of rows to interpret as header rows that should be skipped when reading data rows.
  final pulumi.Input<int?>? headerRows,

  /// The character used to quote column values. Accepts `"` (double quotation mark) or `'` (single quotation mark). If unspecified, defaults to `"` (double quotation mark).
  final pulumi.Input<String?>? quote,

  /// Whether to disable the inference of data types for CSV data. If true, all columns are registered as strings.
  final pulumi.Input<bool?>? typeInferenceDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delimiter': ?delimiter,
      'encoding': ?encoding,
      'headerRows': ?headerRows,
      'quote': ?quote,
      'typeInferenceDisabled': ?typeInferenceDisabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      headerRows: pulumi.decodeOptionalInput(
        map['headerRows'],
        pulumi.decodeInt,
      ),
      quote: pulumi.decodeOptionalInput(map['quote'], pulumi.decodeString),
      typeInferenceDisabled: pulumi.decodeOptionalInput(
        map['typeInferenceDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
