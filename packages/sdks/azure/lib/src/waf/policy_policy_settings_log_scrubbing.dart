// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_policy_settings_log_scrubbing_rule.dart';

class const PolicyPolicySettingsLogScrubbing({
  /// Whether the log scrubbing is enabled or disabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// One or more `scrubbingRule` blocks as define below.
  final pulumi.Input<List<PolicyPolicySettingsLogScrubbingRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyPolicySettingsLogScrubbingRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyPolicySettingsLogScrubbingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyPolicySettingsLogScrubbingRule.fromMap,
        ),
      ),
    );
  }
}
