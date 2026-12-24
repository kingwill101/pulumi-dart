// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_rule_matcher_response_compute_beta.dart';
import 'firewall_policy_rule_secure_tag_response_compute_beta.dart';

/// Represents a rule that describes one or more match conditions along with the action to be taken when traffic matches this condition (allow or deny).
class const FirewallPolicyRuleResponseComputeBeta({
  /// The Action to perform when the client connection triggers the rule. Valid actions are "allow", "deny" and "goto_next".
  required final pulumi.Input<String> action,

  /// An optional description for this resource.
  required final pulumi.Input<String> description,

  /// The direction in which this rule applies.
  required final pulumi.Input<String> direction,

  /// Denotes whether the firewall policy rule is disabled. When set to true, the firewall policy rule is not enforced and traffic behaves as if it did not exist. If this is unspecified, the firewall policy rule will be enabled.
  required final pulumi.Input<bool> disabled,

  /// Denotes whether to enable logging for a particular rule. If logging is enabled, logs will be exported to the configured export destination in Stackdriver. Logs may be exported to BigQuery or Pub/Sub. Note: you cannot enable logging on "goto_next" rules.
  required final pulumi.Input<bool> enableLogging,

  /// [Output only] Type of the resource. Always compute#firewallPolicyRule for firewall policy rules
  required final pulumi.Input<String> kind,

  /// A match condition that incoming traffic is evaluated against. If it evaluates to true, the corresponding 'action' is enforced.
  required final pulumi.Input<FirewallPolicyRuleMatcherResponseComputeBeta>
  match,

  /// An integer indicating the priority of a rule in the list. The priority must be a positive value between 0 and 2147483647. Rules are evaluated from highest to lowest priority where 0 is the highest priority and 2147483647 is the lowest prority.
  required final pulumi.Input<int> priority,

  /// An optional name for the rule. This field is not a unique identifier and can be updated.
  required final pulumi.Input<String> ruleName,

  /// Calculation of the complexity of a single firewall policy rule.
  required final pulumi.Input<int> ruleTupleCount,

  /// A fully-qualified URL of a SecurityProfile resource instance. Example: https://networksecurity.googleapis.com/v1/projects/{project}/locations/{location}/securityProfileGroups/my-security-profile-group Must be specified if action = 'apply_security_profile_group' and cannot be specified for other actions.
  required final pulumi.Input<String> securityProfileGroup,

  /// A list of network resource URLs to which this rule applies. This field allows you to control which network's VMs get this rule. If this field is left blank, all VMs within the organization will receive the rule.
  required final pulumi.Input<List<String>> targetResources,

  /// A list of secure tags that controls which instances the firewall rule applies to. If targetSecureTag are specified, then the firewall rule applies only to instances in the VPC network that have one of those EFFECTIVE secure tags, if all the target_secure_tag are in INEFFECTIVE state, then this rule will be ignored. targetSecureTag may not be set at the same time as targetServiceAccounts. If neither targetServiceAccounts nor targetSecureTag are specified, the firewall rule applies to all instances on the specified network. Maximum number of target label tags allowed is 256.
  required final pulumi.Input<
    List<FirewallPolicyRuleSecureTagResponseComputeBeta>
  >
  targetSecureTags,

  /// A list of service accounts indicating the sets of instances that are applied with this rule.
  required final pulumi.Input<List<String>> targetServiceAccounts,

  /// Boolean flag indicating if the traffic should be TLS decrypted. Can be set only if action = 'apply_security_profile_group' and cannot be set for other actions.
  required final pulumi.Input<bool> tlsInspect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': description,
      'direction': direction,
      'disabled': disabled,
      'enableLogging': enableLogging,
      'kind': kind,
      'match':
          pulumi.Input.mapInputValue<
            FirewallPolicyRuleMatcherResponseComputeBeta,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'priority': priority,
      'ruleName': ruleName,
      'ruleTupleCount': ruleTupleCount,
      'securityProfileGroup': securityProfileGroup,
      'targetResources': targetResources,
      'targetSecureTags':
          pulumi.Input.mapInputValue<
            List<FirewallPolicyRuleSecureTagResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            targetSecureTags,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleSecureTagResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetServiceAccounts': targetServiceAccounts,
      'tlsInspect': tlsInspect,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      enableLogging: pulumi.decodeInput(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      match: pulumi.decodeObjectInput(
        map['match'],
        FirewallPolicyRuleMatcherResponseComputeBeta.fromMap,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      ruleTupleCount: pulumi.decodeInput(
        map['ruleTupleCount'],
        pulumi.decodeInt,
      ),
      securityProfileGroup: pulumi.decodeInput(
        map['securityProfileGroup'],
        pulumi.decodeString,
      ),
      targetResources: pulumi.decodeInput(
        map['targetResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetSecureTags: pulumi.decodeInput(
        map['targetSecureTags'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleSecureTagResponseComputeBeta.fromMap,
        ),
      ),
      targetServiceAccounts: pulumi.decodeInput(
        map['targetServiceAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tlsInspect: pulumi.decodeInput(map['tlsInspect'], pulumi.decodeBool),
    );
  }
}
