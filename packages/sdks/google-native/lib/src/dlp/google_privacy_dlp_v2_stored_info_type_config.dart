// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_dictionary.dart';
import 'google_privacy_dlp_v2_large_custom_dictionary_config.dart';
import 'google_privacy_dlp_v2_regex.dart';

/// Configuration for stored infoTypes. All fields and subfield are provided by the user. For more information, see https://cloud.google.com/dlp/docs/creating-custom-infotypes.
class const GooglePrivacyDlpV2StoredInfoTypeConfig({
  /// Description of the StoredInfoType (max 256 characters).
  final pulumi.Input<String?>? description,

  /// Store dictionary-based CustomInfoType.
  final pulumi.Input<GooglePrivacyDlpV2Dictionary?>? dictionary,

  /// Display name of the StoredInfoType (max 256 characters).
  final pulumi.Input<String?>? displayName,

  /// StoredInfoType where findings are defined by a dictionary of phrases.
  final pulumi.Input<GooglePrivacyDlpV2LargeCustomDictionaryConfig?>?
  largeCustomDictionary,

  /// Store regular expression-based StoredInfoType.
  final pulumi.Input<GooglePrivacyDlpV2Regex?>? regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'dictionary':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Dictionary,
            Map<String, dynamic>
          >(dictionary, (value) => value.toMap()),
      'displayName': ?displayName,
      'largeCustomDictionary':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2LargeCustomDictionaryConfig,
            Map<String, dynamic>
          >(largeCustomDictionary, (value) => value.toMap()),
      'regex':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Regex,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dictionary: pulumi.decodeOptionalObjectInput(
        map['dictionary'],
        GooglePrivacyDlpV2Dictionary.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      largeCustomDictionary: pulumi.decodeOptionalObjectInput(
        map['largeCustomDictionary'],
        GooglePrivacyDlpV2LargeCustomDictionaryConfig.fromMap,
      ),
      regex: pulumi.decodeOptionalObjectInput(
        map['regex'],
        GooglePrivacyDlpV2Regex.fromMap,
      ),
    );
  }
}
