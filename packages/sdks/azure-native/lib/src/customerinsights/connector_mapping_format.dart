// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'format_types.dart';

/// Connector mapping property format.
class const ConnectorMappingFormat({
  /// The oData language.
  final pulumi.Input<String?>? acceptLanguage,

  /// Character separating array elements.
  final pulumi.Input<String?>? arraySeparator,

  /// The character that signifies a break between columns.
  final pulumi.Input<String?>? columnDelimiter,

  /// The type mapping format.
  required final pulumi.Input<FormatTypes> formatType,

  /// Quote character, used to indicate enquoted fields.
  final pulumi.Input<String?>? quoteCharacter,

  /// Escape character for quotes, can be the same as the quoteCharacter.
  final pulumi.Input<String?>? quoteEscapeCharacter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'arraySeparator': ?arraySeparator,
      'columnDelimiter': ?columnDelimiter,
      'formatType': pulumi.Input.mapInputValue<FormatTypes, String>(
        formatType,
        (value) => value.wireValue,
      ),
      'quoteCharacter': ?quoteCharacter,
      'quoteEscapeCharacter': ?quoteEscapeCharacter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptionalInput(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      arraySeparator: pulumi.decodeOptionalInput(
        map['arraySeparator'],
        pulumi.decodeString,
      ),
      columnDelimiter: pulumi.decodeOptionalInput(
        map['columnDelimiter'],
        pulumi.decodeString,
      ),
      formatType: pulumi.decodeEnumInput(
        map['formatType'],
        FormatTypes.fromValue,
      ),
      quoteCharacter: pulumi.decodeOptionalInput(
        map['quoteCharacter'],
        pulumi.decodeString,
      ),
      quoteEscapeCharacter: pulumi.decodeOptionalInput(
        map['quoteEscapeCharacter'],
        pulumi.decodeString,
      ),
    );
  }
}
