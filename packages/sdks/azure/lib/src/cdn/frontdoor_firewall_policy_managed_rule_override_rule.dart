// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_firewall_policy_managed_rule_override_rule_exclusion.dart';

class const FrontdoorFirewallPolicyManagedRuleOverrideRule({
  /// The action to be applied when the managed rule matches or when the anomaly score is 5 or greater. Possible values are `Allow`, `CAPTCHA`, `Log`, `Block`, `Redirect`, `AnomalyScoring` and `JSChallenge`.
  ///
  /// &gt; **Note:** Possible values for `DefaultRuleSet 1.1` and below are `Allow`, `Log`, `Block`, or `Redirect`.
  ///
  /// &gt; **Note:** Possible values for `DefaultRuleSet 2.0` and above are `Log` or `AnomalyScoring`.
  ///
  /// &gt; **Note:** Possible values for `Microsoft_BotManagerRuleSet` are `Allow`, `Log`, `Block`, `Redirect`, or `JSChallenge`.
  ///
  /// &gt; **Note:** Please see the `DefaultRuleSet` [product documentation](https://learn.microsoft.com/azure/web-application-firewall/afds/waf-front-door-drs?tabs=drs20#anomaly-scoring-mode) or the `Microsoft_BotManagerRuleSet` [product documentation](https://learn.microsoft.com/azure/web-application-firewall/afds/afds-overview) for more information.
  ///
  /// &gt; **Note:** Setting the `action` field to `JSChallenge` is currently in **PREVIEW**. Please see the [Supplemental Terms of Use for Microsoft Azure Previews](https://azure.microsoft.com/support/legal/preview-supplemental-terms/) for legal terms that apply to Azure features that are in beta, preview, or otherwise not yet released into general availability.
  required final pulumi.Input<String> action,

  /// Is the managed rule override enabled or disabled. Defaults to `false`
  final pulumi.Input<bool?>? enabled,

  /// One or more `exclusion` blocks as defined below.
  final pulumi.Input<
    List<FrontdoorFirewallPolicyManagedRuleOverrideRuleExclusion>?
  >?
  exclusions,

  /// Identifier for the managed rule.
  required final pulumi.Input<String> ruleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'enabled': ?enabled,
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorFirewallPolicyManagedRuleOverrideRuleExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorFirewallPolicyManagedRuleOverrideRuleExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleId': ruleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorFirewallPolicyManagedRuleOverrideRuleExclusion.fromMap,
        ),
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
    );
  }
}
