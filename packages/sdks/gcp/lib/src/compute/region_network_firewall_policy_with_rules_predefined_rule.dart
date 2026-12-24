// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_network_firewall_policy_with_rules_predefined_rule_match.dart';
import 'region_network_firewall_policy_with_rules_predefined_rule_target_secure_tag.dart';

class const RegionNetworkFirewallPolicyWithRulesPredefinedRule({
  /// (Output)
  /// The Action to perform when the client connection triggers the rule. Can currently be either
  /// "allow", "deny", "applySecurityProfileGroup" or "gotoNext".
  final pulumi.Input<String?>? action,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// The direction in which this rule applies. If unspecified an INGRESS rule is created.
  final pulumi.Input<String?>? direction,

  /// (Output)
  /// Denotes whether the firewall policy rule is disabled. When set to true,
  /// the firewall policy rule is not enforced and traffic behaves as if it did
  /// not exist. If this is unspecified, the firewall policy rule will be
  /// enabled.
  final pulumi.Input<bool?>? disabled,

  /// (Output)
  /// Denotes whether to enable logging for a particular rule.
  /// If logging is enabled, logs will be exported to the
  /// configured export destination in Stackdriver.
  final pulumi.Input<bool?>? enableLogging,

  /// (Output)
  /// A match condition that incoming traffic is evaluated against. If it evaluates to true, the corresponding 'action' is enforced.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionNetworkFirewallPolicyWithRulesPredefinedRuleMatch>?
  >?
  matches,

  /// (Output)
  /// An integer indicating the priority of a rule in the list. The priority must be a value
  /// between 0 and 2147483647. Rules are evaluated from highest to lowest priority where 0 is the
  /// highest priority and 2147483647 is the lowest priority.
  final pulumi.Input<int?>? priority,

  /// (Output)
  /// An optional name for the rule. This field is not a unique identifier
  /// and can be updated.
  final pulumi.Input<String?>? ruleName,

  /// (Output)
  /// A fully-qualified URL of a SecurityProfile resource instance.
  /// Example:
  /// https://networksecurity.googleapis.com/v1/projects/{project}/locations/{location}/securityProfileGroups/my-security-profile-group
  /// Must be specified if action is 'apply_security_profile_group'.
  final pulumi.Input<String?>? securityProfileGroup,

  /// (Output)
  /// A list of secure tags that controls which instances the firewall rule
  /// applies to. If &lt;code&gt;targetSecureTag&lt;/code&gt; are specified, then the
  /// firewall rule applies only to instances in the VPC network that have one
  /// of those EFFECTIVE secure tags, if all the targetSecureTag are in
  /// INEFFECTIVE state, then this rule will be ignored.
  /// &lt;code&gt;targetSecureTag&lt;/code&gt; may not be set at the same time as
  /// &lt;code&gt;targetServiceAccounts&lt;/code&gt;.
  /// If neither &lt;code&gt;targetServiceAccounts&lt;/code&gt; nor
  /// &lt;code&gt;targetSecureTag&lt;/code&gt; are specified, the firewall rule applies
  /// to all instances on the specified network.
  /// Maximum number of target label tags allowed is 256.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionNetworkFirewallPolicyWithRulesPredefinedRuleTargetSecureTag>?
  >?
  targetSecureTags,

  /// (Output)
  /// A list of service accounts indicating the sets of
  /// instances that are applied with this rule.
  final pulumi.Input<List<String>?>? targetServiceAccounts,

  /// (Output)
  /// Boolean flag indicating if the traffic should be TLS decrypted.
  /// It can be set only if action = 'apply_security_profile_group' and cannot be set for other actions.
  final pulumi.Input<bool?>? tlsInspect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'direction': ?direction,
      'disabled': ?disabled,
      'enableLogging': ?enableLogging,
      'matches':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionNetworkFirewallPolicyWithRulesPredefinedRuleMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkFirewallPolicyWithRulesPredefinedRuleMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': ?priority,
      'ruleName': ?ruleName,
      'securityProfileGroup': ?securityProfileGroup,
      'targetSecureTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionNetworkFirewallPolicyWithRulesPredefinedRuleTargetSecureTag
            >,
            List<Map<String, dynamic>>
          >(
            targetSecureTags,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkFirewallPolicyWithRulesPredefinedRuleTargetSecureTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetServiceAccounts': ?targetServiceAccounts,
      'tlsInspect': ?tlsInspect,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      enableLogging: pulumi.decodeOptionalInput(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      matches: pulumi.decodeOptionalInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionNetworkFirewallPolicyWithRulesPredefinedRuleMatch.fromMap,
        ),
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      securityProfileGroup: pulumi.decodeOptionalInput(
        map['securityProfileGroup'],
        pulumi.decodeString,
      ),
      targetSecureTags: pulumi.decodeOptionalInput(
        map['targetSecureTags'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionNetworkFirewallPolicyWithRulesPredefinedRuleTargetSecureTag
              .fromMap,
        ),
      ),
      targetServiceAccounts: pulumi.decodeOptionalInput(
        map['targetServiceAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tlsInspect: pulumi.decodeOptionalInput(
        map['tlsInspect'],
        pulumi.decodeBool,
      ),
    );
  }
}
