// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_proximity.dart';
import 'google_privacy_dlp_v2_regex.dart';

/// The rule to exclude findings based on a hotword. For record inspection of tables, column names are considered hotwords. An example of this is to exclude a finding if it belongs to a BigQuery column that matches a specific pattern.
class const GooglePrivacyDlpV2ExcludeByHotword({
  /// Regular expression pattern defining what qualifies as a hotword.
  final pulumi.Input<GooglePrivacyDlpV2Regex?>? hotwordRegex,

  /// Range of characters within which the entire hotword must reside. The total length of the window cannot exceed 1000 characters. The windowBefore property in proximity should be set to 1 if the hotword needs to be included in a column header.
  final pulumi.Input<GooglePrivacyDlpV2Proximity?>? proximity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hotwordRegex':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Regex,
            Map<String, dynamic>
          >(hotwordRegex, (value) => value.toMap()),
      'proximity':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Proximity,
            Map<String, dynamic>
          >(proximity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hotwordRegex: pulumi.decodeOptionalObjectInput(
        map['hotwordRegex'],
        GooglePrivacyDlpV2Regex.fromMap,
      ),
      proximity: pulumi.decodeOptionalObjectInput(
        map['proximity'],
        GooglePrivacyDlpV2Proximity.fromMap,
      ),
    );
  }
}
