// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a single glossary term
class const GlossaryTerm({
  /// The language for this glossary term.
  final pulumi.Input<String?>? languageCode,

  /// The text for the glossary term.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'languageCode': ?languageCode, 'text': ?text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
