// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a single glossary term
class const GlossaryTermResponse({
  /// The language for this glossary term.
  required final pulumi.Input<String> languageCode,

  /// The text for the glossary term.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'languageCode': languageCode, 'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
