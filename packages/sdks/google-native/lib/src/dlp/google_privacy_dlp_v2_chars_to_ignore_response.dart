// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Characters to skip when doing deidentification of a value. These will be left alone and skipped.
class const GooglePrivacyDlpV2CharsToIgnoreResponse({
  /// Characters to not transform when masking.
  required final pulumi.Input<String> charactersToSkip,

  /// Common characters to not transform when masking. Useful to avoid removing punctuation.
  required final pulumi.Input<String> commonCharactersToIgnore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'charactersToSkip': charactersToSkip,
      'commonCharactersToIgnore': commonCharactersToIgnore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      charactersToSkip: pulumi.decodeInput(
        map['charactersToSkip'],
        pulumi.decodeString,
      ),
      commonCharactersToIgnore: pulumi.decodeInput(
        map['commonCharactersToIgnore'],
        pulumi.decodeString,
      ),
    );
  }
}
