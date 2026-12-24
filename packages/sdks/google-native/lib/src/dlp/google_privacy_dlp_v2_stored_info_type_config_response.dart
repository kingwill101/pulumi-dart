// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_dictionary_response.dart';
import 'google_privacy_dlp_v2_large_custom_dictionary_config_response.dart';
import 'google_privacy_dlp_v2_regex_response.dart';

/// Configuration for stored infoTypes. All fields and subfield are provided by the user. For more information, see https://cloud.google.com/dlp/docs/creating-custom-infotypes.
class const GooglePrivacyDlpV2StoredInfoTypeConfigResponse({
  /// Description of the StoredInfoType (max 256 characters).
  required final pulumi.Input<String> description,

  /// Store dictionary-based CustomInfoType.
  required final pulumi.Input<GooglePrivacyDlpV2DictionaryResponse> dictionary,

  /// Display name of the StoredInfoType (max 256 characters).
  required final pulumi.Input<String> displayName,

  /// StoredInfoType where findings are defined by a dictionary of phrases.
  required final pulumi.Input<
    GooglePrivacyDlpV2LargeCustomDictionaryConfigResponse
  >
  largeCustomDictionary,

  /// Store regular expression-based StoredInfoType.
  required final pulumi.Input<GooglePrivacyDlpV2RegexResponse> regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'dictionary':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DictionaryResponse,
            Map<String, dynamic>
          >(dictionary, (value) => value.toMap()),
      'displayName': displayName,
      'largeCustomDictionary':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2LargeCustomDictionaryConfigResponse,
            Map<String, dynamic>
          >(largeCustomDictionary, (value) => value.toMap()),
      'regex':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RegexResponse,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      dictionary: pulumi.decodeObjectInput(
        map['dictionary'],
        GooglePrivacyDlpV2DictionaryResponse.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      largeCustomDictionary: pulumi.decodeObjectInput(
        map['largeCustomDictionary'],
        GooglePrivacyDlpV2LargeCustomDictionaryConfigResponse.fromMap,
      ),
      regex: pulumi.decodeObjectInput(
        map['regex'],
        GooglePrivacyDlpV2RegexResponse.fromMap,
      ),
    );
  }
}
