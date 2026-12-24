// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Detected language for a structural component.
class const GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse({
  /// Confidence of detected language. Range `[0, 1]`.
  required final pulumi.Input<double> confidence,

  /// The [BCP-47 language code](https://www.unicode.org/reports/tr35/#Unicode_locale_identifier), such as `en-US` or `sr-Latn`.
  required final pulumi.Input<String> languageCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidence': confidence,
      'languageCode': languageCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidence: pulumi.decodeInput(map['confidence'], pulumi.decodeNumber),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
    );
  }
}
