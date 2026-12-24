// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableExternalDataConfigurationCsvOption({
  /// Indicates if BigQuery should accept rows that are missing trailing optional columns.
  required final pulumi.Input<bool> allowJaggedRows,

  /// Indicates if BigQuery should allow quoted data sections that contain newline characters in a CSV file. The default value is false.
  required final pulumi.Input<bool> allowQuotedNewlines,

  /// The character encoding of the data. The supported values are UTF-8 or ISO-8859-1.
  required final pulumi.Input<String> encoding,

  /// The separator for fields in a CSV file.
  required final pulumi.Input<String> fieldDelimiter,

  /// The value that is used to quote data sections in a CSV file. If your data does not contain quoted sections, set the property value to an empty string. If your data contains quoted newline characters, you must also set the allowQuotedNewlines property to true. The API-side default is ", specified in Terraform escaped as \". Due to limitations with Terraform default values, this value is required to be explicitly set.
  required final pulumi.Input<String> quote,

  /// The number of rows at the top of a CSV file that BigQuery will skip when reading the data.
  required final pulumi.Input<int> skipLeadingRows,

  /// Specifies how source columns are matched to the table schema. Valid values are POSITION (columns matched by position, assuming same ordering) or NAME (columns matched by name, reads header row and reorders columns to align with schema field names).
  required final pulumi.Input<String> sourceColumnMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowJaggedRows': allowJaggedRows,
      'allowQuotedNewlines': allowQuotedNewlines,
      'encoding': encoding,
      'fieldDelimiter': fieldDelimiter,
      'quote': quote,
      'skipLeadingRows': skipLeadingRows,
      'sourceColumnMatch': sourceColumnMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowJaggedRows: pulumi.decodeInput(
        map['allowJaggedRows'],
        pulumi.decodeBool,
      ),
      allowQuotedNewlines: pulumi.decodeInput(
        map['allowQuotedNewlines'],
        pulumi.decodeBool,
      ),
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
      fieldDelimiter: pulumi.decodeInput(
        map['fieldDelimiter'],
        pulumi.decodeString,
      ),
      quote: pulumi.decodeInput(map['quote'], pulumi.decodeString),
      skipLeadingRows: pulumi.decodeInput(
        map['skipLeadingRows'],
        pulumi.decodeInt,
      ),
      sourceColumnMatch: pulumi.decodeInput(
        map['sourceColumnMatch'],
        pulumi.decodeString,
      ),
    );
  }
}
