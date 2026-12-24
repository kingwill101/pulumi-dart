// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Used with unidirectional glossaries.
class const LanguageCodePairResponseTranslateV3beta1({
  /// The BCP-47 language code of the input text, for example, "en-US". Expected to be an exact match for GlossaryTerm.language_code.
  required final pulumi.Input<String> sourceLanguageCode,

  /// The BCP-47 language code for translation output, for example, "zh-CN". Expected to be an exact match for GlossaryTerm.language_code.
  required final pulumi.Input<String> targetLanguageCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceLanguageCode': sourceLanguageCode,
      'targetLanguageCode': targetLanguageCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceLanguageCode: pulumi.decodeInput(
        map['sourceLanguageCode'],
        pulumi.decodeString,
      ),
      targetLanguageCode: pulumi.decodeInput(
        map['targetLanguageCode'],
        pulumi.decodeString,
      ),
    );
  }
}
