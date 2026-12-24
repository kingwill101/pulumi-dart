// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_chars_to_ignore_common_characters_to_ignore.dart';

/// Characters to skip when doing deidentification of a value. These will be left alone and skipped.
class const GooglePrivacyDlpV2CharsToIgnore({
  /// Characters to not transform when masking.
  final pulumi.Input<String?>? charactersToSkip,

  /// Common characters to not transform when masking. Useful to avoid removing punctuation.
  final pulumi.Input<GooglePrivacyDlpV2CharsToIgnoreCommonCharactersToIgnore?>?
  commonCharactersToIgnore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'charactersToSkip': ?charactersToSkip,
      'commonCharactersToIgnore':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2CharsToIgnoreCommonCharactersToIgnore,
            String
          >(commonCharactersToIgnore, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      charactersToSkip: pulumi.decodeOptionalInput(
        map['charactersToSkip'],
        pulumi.decodeString,
      ),
      commonCharactersToIgnore: pulumi.decodeEnumOptionalInput(
        map['commonCharactersToIgnore'],
        GooglePrivacyDlpV2CharsToIgnoreCommonCharactersToIgnore.fromValue,
      ),
    );
  }
}
