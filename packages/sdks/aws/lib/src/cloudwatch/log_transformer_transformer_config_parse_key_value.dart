// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigParseKeyValue({
  /// Specifies the destination field to put the extracted key-value pairs into.
  final pulumi.Input<String?>? destination,

  /// Specifies the field delimiter string that is used between key-value pairs in the original log events. Defaults to the ampersand `&` character.
  final pulumi.Input<String?>? fieldDelimiter,

  /// Specifies a prefix that will be added to all transformed keys.
  final pulumi.Input<String?>? keyPrefix,

  /// Specifies the delimiter string to use between the key and value in each pair in the transformed log event. Defaults to the equal `=` character.
  final pulumi.Input<String?>? keyValueDelimiter,

  /// Specifies a value to insert into the value field in the result if a key-value pair is not successfully split.
  final pulumi.Input<String?>? nonMatchValue,

  /// Specifies whether to overwrite the value if the destination key already exists. Defaults to `false`.
  final pulumi.Input<bool?>? overwriteIfExists,

  /// Specifies the path to the field in the log event that will be parsed. Defaults to `@message`.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'fieldDelimiter': ?fieldDelimiter,
      'keyPrefix': ?keyPrefix,
      'keyValueDelimiter': ?keyValueDelimiter,
      'nonMatchValue': ?nonMatchValue,
      'overwriteIfExists': ?overwriteIfExists,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      fieldDelimiter: pulumi.decodeOptionalInput(
        map['fieldDelimiter'],
        pulumi.decodeString,
      ),
      keyPrefix: pulumi.decodeOptionalInput(
        map['keyPrefix'],
        pulumi.decodeString,
      ),
      keyValueDelimiter: pulumi.decodeOptionalInput(
        map['keyValueDelimiter'],
        pulumi.decodeString,
      ),
      nonMatchValue: pulumi.decodeOptionalInput(
        map['nonMatchValue'],
        pulumi.decodeString,
      ),
      overwriteIfExists: pulumi.decodeOptionalInput(
        map['overwriteIfExists'],
        pulumi.decodeBool,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
