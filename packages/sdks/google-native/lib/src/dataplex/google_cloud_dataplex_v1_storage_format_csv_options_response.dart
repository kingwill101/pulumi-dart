// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes CSV and similar semi-structured data formats.
class const GoogleCloudDataplexV1StorageFormatCsvOptionsResponse({
  /// Optional. The delimiter used to separate values. Defaults to ','.
  required final pulumi.Input<String> delimiter,

  /// Optional. The character encoding of the data. Accepts "US-ASCII", "UTF-8", and "ISO-8859-1". Defaults to UTF-8 if unspecified.
  required final pulumi.Input<String> encoding,

  /// Optional. The number of rows to interpret as header rows that should be skipped when reading data rows. Defaults to 0.
  required final pulumi.Input<int> headerRows,

  /// Optional. The character used to quote column values. Accepts '"' (double quotation mark) or ''' (single quotation mark). Defaults to '"' (double quotation mark) if unspecified.
  required final pulumi.Input<String> quote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delimiter': delimiter,
      'encoding': encoding,
      'headerRows': headerRows,
      'quote': quote,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimiter: pulumi.decodeInput(map['delimiter'], pulumi.decodeString),
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
      headerRows: pulumi.decodeInput(map['headerRows'], pulumi.decodeInt),
      quote: pulumi.decodeInput(map['quote'], pulumi.decodeString),
    );
  }
}
