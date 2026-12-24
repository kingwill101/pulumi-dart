// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexSearchIndexOptions({
  /// Optional. The language code used to parse all text fields included in the search index,
  /// for example, "en", "es", "jp".
  final pulumi.Input<String?>? textLanguage,

  /// Optional. The path to the field that records the text language override of each document.
  final pulumi.Input<String?>? textLanguageOverrideFieldPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'textLanguage': ?textLanguage,
      'textLanguageOverrideFieldPath': ?textLanguageOverrideFieldPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      textLanguage: pulumi.decodeOptionalInput(
        map['textLanguage'],
        pulumi.decodeString,
      ),
      textLanguageOverrideFieldPath: pulumi.decodeOptionalInput(
        map['textLanguageOverrideFieldPath'],
        pulumi.decodeString,
      ),
    );
  }
}
