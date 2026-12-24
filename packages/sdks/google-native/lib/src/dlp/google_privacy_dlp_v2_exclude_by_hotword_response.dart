// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_proximity_response.dart';
import 'google_privacy_dlp_v2_regex_response.dart';

/// The rule to exclude findings based on a hotword. For record inspection of tables, column names are considered hotwords. An example of this is to exclude a finding if it belongs to a BigQuery column that matches a specific pattern.
class const GooglePrivacyDlpV2ExcludeByHotwordResponse({
  /// Regular expression pattern defining what qualifies as a hotword.
  required final pulumi.Input<GooglePrivacyDlpV2RegexResponse> hotwordRegex,

  /// Range of characters within which the entire hotword must reside. The total length of the window cannot exceed 1000 characters. The windowBefore property in proximity should be set to 1 if the hotword needs to be included in a column header.
  required final pulumi.Input<GooglePrivacyDlpV2ProximityResponse> proximity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hotwordRegex':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RegexResponse,
            Map<String, dynamic>
          >(hotwordRegex, (value) => value.toMap()),
      'proximity':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ProximityResponse,
            Map<String, dynamic>
          >(proximity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hotwordRegex: pulumi.decodeObjectInput(
        map['hotwordRegex'],
        GooglePrivacyDlpV2RegexResponse.fromMap,
      ),
      proximity: pulumi.decodeObjectInput(
        map['proximity'],
        GooglePrivacyDlpV2ProximityResponse.fromMap,
      ),
    );
  }
}
