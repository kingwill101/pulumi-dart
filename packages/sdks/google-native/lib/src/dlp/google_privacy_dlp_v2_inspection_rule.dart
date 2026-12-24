// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_exclusion_rule.dart';
import 'google_privacy_dlp_v2_hotword_rule.dart';

/// A single inspection rule to be applied to infoTypes, specified in `InspectionRuleSet`.
class const GooglePrivacyDlpV2InspectionRule({
  /// Exclusion rule.
  final pulumi.Input<GooglePrivacyDlpV2ExclusionRule?>? exclusionRule,

  /// Hotword-based detection rule.
  final pulumi.Input<GooglePrivacyDlpV2HotwordRule?>? hotwordRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionRule':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2ExclusionRule,
            Map<String, dynamic>
          >(exclusionRule, (value) => value.toMap()),
      'hotwordRule':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2HotwordRule,
            Map<String, dynamic>
          >(hotwordRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionRule: pulumi.decodeOptionalObjectInput(
        map['exclusionRule'],
        GooglePrivacyDlpV2ExclusionRule.fromMap,
      ),
      hotwordRule: pulumi.decodeOptionalObjectInput(
        map['hotwordRule'],
        GooglePrivacyDlpV2HotwordRule.fromMap,
      ),
    );
  }
}
