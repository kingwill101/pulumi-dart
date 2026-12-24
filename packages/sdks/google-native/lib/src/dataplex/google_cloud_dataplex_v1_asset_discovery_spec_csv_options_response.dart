// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe CSV and similar semi-structured data formats.
class const GoogleCloudDataplexV1AssetDiscoverySpecCsvOptionsResponse({
  /// Optional. The delimiter being used to separate values. This defaults to ','.
  required final pulumi.Input<String> delimiter,

  /// Optional. Whether to disable the inference of data type for CSV data. If true, all columns will be registered as strings.
  required final pulumi.Input<bool> disableTypeInference,

  /// Optional. The character encoding of the data. The default is UTF-8.
  required final pulumi.Input<String> encoding,

  /// Optional. The number of rows to interpret as header rows that should be skipped when reading data rows.
  required final pulumi.Input<int> headerRows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delimiter': delimiter,
      'disableTypeInference': disableTypeInference,
      'encoding': encoding,
      'headerRows': headerRows,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimiter: pulumi.decodeInput(map['delimiter'], pulumi.decodeString),
      disableTypeInference: pulumi.decodeInput(
        map['disableTypeInference'],
        pulumi.decodeBool,
      ),
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
      headerRows: pulumi.decodeInput(map['headerRows'], pulumi.decodeInt),
    );
  }
}
