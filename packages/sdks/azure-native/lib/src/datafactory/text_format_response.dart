// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data stored in text format.
class const TextFormatResponse({
  /// The column delimiter. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? columnDelimiter,

  /// Deserializer. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? deserializer,

  /// The code page name of the preferred encoding. If miss, the default value is ΓÇ£utf-8ΓÇ¥, unless BOM denotes another Unicode encoding. Refer to the ΓÇ£NameΓÇ¥ column of the table in the following link to set supported values: https://msdn.microsoft.com/library/system.text.encoding.aspx. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? encodingName,

  /// The escape character. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? escapeChar,

  /// When used as input, treat the first row of data as headers. When used as output,write the headers into the output as the first row of data. The default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? firstRowAsHeader,

  /// The null value string. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? nullValue,

  /// The quote character. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? quoteChar,

  /// The row delimiter. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? rowDelimiter,

  /// Serializer. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? serializer,

  /// The number of lines/rows to be skipped when parsing text files. The default value is 0. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? skipLineCount,

  /// Treat empty column values in the text file as null. The default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? treatEmptyAsNull,

  /// Type of dataset storage format.
  /// Expected value is 'TextFormat'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnDelimiter': ?columnDelimiter,
      'deserializer': ?deserializer,
      'encodingName': ?encodingName,
      'escapeChar': ?escapeChar,
      'firstRowAsHeader': ?firstRowAsHeader,
      'nullValue': ?nullValue,
      'quoteChar': ?quoteChar,
      'rowDelimiter': ?rowDelimiter,
      'serializer': ?serializer,
      'skipLineCount': ?skipLineCount,
      'treatEmptyAsNull': ?treatEmptyAsNull,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnDelimiter: pulumi.decodeOptionalInput(
        map['columnDelimiter'],
        (value) => value,
      ),
      deserializer: pulumi.decodeOptionalInput(
        map['deserializer'],
        (value) => value,
      ),
      encodingName: pulumi.decodeOptionalInput(
        map['encodingName'],
        (value) => value,
      ),
      escapeChar: pulumi.decodeOptionalInput(
        map['escapeChar'],
        (value) => value,
      ),
      firstRowAsHeader: pulumi.decodeOptionalInput(
        map['firstRowAsHeader'],
        (value) => value,
      ),
      nullValue: pulumi.decodeOptionalInput(map['nullValue'], (value) => value),
      quoteChar: pulumi.decodeOptionalInput(map['quoteChar'], (value) => value),
      rowDelimiter: pulumi.decodeOptionalInput(
        map['rowDelimiter'],
        (value) => value,
      ),
      serializer: pulumi.decodeOptionalInput(
        map['serializer'],
        (value) => value,
      ),
      skipLineCount: pulumi.decodeOptionalInput(
        map['skipLineCount'],
        (value) => value,
      ),
      treatEmptyAsNull: pulumi.decodeOptionalInput(
        map['treatEmptyAsNull'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
