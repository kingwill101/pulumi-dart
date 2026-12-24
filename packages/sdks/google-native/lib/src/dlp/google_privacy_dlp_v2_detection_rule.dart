// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_hotword_rule.dart';

/// Deprecated; use `InspectionRuleSet` instead. Rule for modifying a `CustomInfoType` to alter behavior under certain circumstances, depending on the specific details of the rule. Not supported for the `surrogate_type` custom infoType.
class const GooglePrivacyDlpV2DetectionRule({
  /// Hotword-based detection rule.
  final pulumi.Input<GooglePrivacyDlpV2HotwordRule?>? hotwordRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hotwordRule':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2HotwordRule,
            Map<String, dynamic>
          >(hotwordRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hotwordRule: pulumi.decodeOptionalObjectInput(
        map['hotwordRule'],
        GooglePrivacyDlpV2HotwordRule.fromMap,
      ),
    );
  }
}
