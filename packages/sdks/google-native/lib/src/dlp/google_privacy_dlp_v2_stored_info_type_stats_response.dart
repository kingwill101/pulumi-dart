// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_large_custom_dictionary_stats_response.dart';

/// Statistics for a StoredInfoType.
class const GooglePrivacyDlpV2StoredInfoTypeStatsResponse({
  /// StoredInfoType where findings are defined by a dictionary of phrases.
  required final pulumi.Input<
    GooglePrivacyDlpV2LargeCustomDictionaryStatsResponse
  >
  largeCustomDictionary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'largeCustomDictionary':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2LargeCustomDictionaryStatsResponse,
            Map<String, dynamic>
          >(largeCustomDictionary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      largeCustomDictionary: pulumi.decodeObjectInput(
        map['largeCustomDictionary'],
        GooglePrivacyDlpV2LargeCustomDictionaryStatsResponse.fromMap,
      ),
    );
  }
}
