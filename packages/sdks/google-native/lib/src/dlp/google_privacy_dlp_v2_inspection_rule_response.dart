// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_exclusion_rule_response.dart';
import 'google_privacy_dlp_v2_hotword_rule_response.dart';

/// A single inspection rule to be applied to infoTypes, specified in `InspectionRuleSet`.
class const GooglePrivacyDlpV2InspectionRuleResponse({
  /// Exclusion rule.
  required final pulumi.Input<GooglePrivacyDlpV2ExclusionRuleResponse>
  exclusionRule,

  /// Hotword-based detection rule.
  required final pulumi.Input<GooglePrivacyDlpV2HotwordRuleResponse>
  hotwordRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionRule':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ExclusionRuleResponse,
            Map<String, dynamic>
          >(exclusionRule, (value) => value.toMap()),
      'hotwordRule':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2HotwordRuleResponse,
            Map<String, dynamic>
          >(hotwordRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionRule: pulumi.decodeObjectInput(
        map['exclusionRule'],
        GooglePrivacyDlpV2ExclusionRuleResponse.fromMap,
      ),
      hotwordRule: pulumi.decodeObjectInput(
        map['hotwordRule'],
        GooglePrivacyDlpV2HotwordRuleResponse.fromMap,
      ),
    );
  }
}
