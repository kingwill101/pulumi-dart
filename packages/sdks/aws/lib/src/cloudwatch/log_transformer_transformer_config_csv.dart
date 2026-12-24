// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigCsv({
  /// Specifies the names to use for the columns in the transformed log event. If not specified, default column names (`[column_1, column2 ...]`) are used.
  final pulumi.Input<List<String>?>? columns,

  /// Specifies the character used to separate each column in the original comma-separated value log event. Defaults to the comma `,` character.
  final pulumi.Input<String?>? delimiter,

  /// Specifies the character used as a text qualifier for a single column of data. Defaults to the double quotation mark `"` character.
  final pulumi.Input<String?>? quoteCharacter,

  /// Specifies the path to the field in the log event that has the comma separated values to be parsed. If omitted, the whole log message is processed.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': ?columns,
      'delimiter': ?delimiter,
      'quoteCharacter': ?quoteCharacter,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      quoteCharacter: pulumi.decodeOptionalInput(
        map['quoteCharacter'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
