// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for the text matching ruleset. For example, if the configuration is to deny "hello world" for partial case-insensitive words then "chello worlds" would get detected and the resulting file would be denied.
class TextMatch {
  /// Specifies the text matching conditions based on casing. For more detail please refer to the Casing model.
  final pulumi.Input<dynamic> caseSensitivity;

  /// Specifies the text matching condition for text comparison. For more detail please refer to the MatchType model.
  final pulumi.Input<dynamic> matchType;

  /// The word or phrase to match against replicated content. A phrase with spaces will be considered a single substring.
  final pulumi.Input<String> text;

  /// Creates a new [TextMatch].
  /// [caseSensitivity] Specifies the text matching conditions based on casing. For more detail please refer to the Casing model.
  /// [matchType] Specifies the text matching condition for text comparison. For more detail please refer to the MatchType model.
  /// [text] The word or phrase to match against replicated content. A phrase with spaces will be considered a single substring.
  new({
    pulumi.Input<dynamic>? caseSensitivity,
    pulumi.Input<dynamic>? matchType,
    required this.text,
  }) : caseSensitivity =
           caseSensitivity ?? pulumi.Input.fromValue('Insensitive'),
       matchType = matchType ?? pulumi.Input.fromValue('Partial');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitivity': caseSensitivity,
      'matchType': matchType,
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitivity: pulumi.decodeInput(
        map['caseSensitivity'],
        (value) => value,
      ),
      matchType: pulumi.decodeInput(map['matchType'], (value) => value),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
