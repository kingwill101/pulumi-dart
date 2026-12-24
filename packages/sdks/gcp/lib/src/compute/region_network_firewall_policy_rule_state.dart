// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_network_firewall_policy_rule_match.dart';
import 'region_network_firewall_policy_rule_target_secure_tag.dart';

/// Input properties used for looking up and filtering RegionNetworkFirewallPolicyRule resources.
class const RegionNetworkFirewallPolicyRuleState({
  /// The Action to perform when the client connection triggers the rule. Valid actions are "allow", "deny", "gotoNext" and "applySecurityProfileGroup".
  final pulumi.Input<String?>? action,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description for this resource.
  final pulumi.Input<String?>? description,

  /// The direction in which this rule applies.
  /// Possible values are: `INGRESS`, `EGRESS`.
  final pulumi.Input<String?>? direction,

  /// Denotes whether the firewall policy rule is disabled.
  /// When set to true, the firewall policy rule is not enforced and traffic behaves as if it did not exist.
  /// If this is unspecified, the firewall policy rule will be enabled.
  final pulumi.Input<bool?>? disabled,

  /// Denotes whether to enable logging for a particular rule.
  /// If logging is enabled, logs will be exported to the configured export destination in Stackdriver.
  /// Logs may be exported to BigQuery or Pub/Sub.
  /// Note: you cannot enable logging on "gotoNext" rules.
  final pulumi.Input<bool?>? enableLogging,

  /// The firewall policy of the resource.
  final pulumi.Input<String?>? firewallPolicy,

  /// Type of the resource. Always `compute#firewallPolicyRule` for firewall policy rules
  final pulumi.Input<String?>? kind,

  /// A match condition that incoming traffic is evaluated against. If it evaluates to true, the corresponding 'action' is enforced.
  /// Structure is documented below.
  final pulumi.Input<RegionNetworkFirewallPolicyRuleMatch?>? match,

  /// An integer indicating the priority of a rule in the list.
  /// The priority must be a positive value between 0 and 2147483647.
  /// Rules are evaluated from highest to lowest priority where 0 is the highest priority and 2147483647 is the lowest prority.
  final pulumi.Input<int?>? priority,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The location of this resource.
  final pulumi.Input<String?>? region,

  /// An optional name for the rule. This field is not a unique identifier and can be updated.
  final pulumi.Input<String?>? ruleName,

  /// Calculation of the complexity of a single firewall policy rule.
  final pulumi.Input<int?>? ruleTupleCount,

  /// A fully-qualified URL of a SecurityProfile resource instance.
  /// Example: https://networksecurity.googleapis.com/v1/projects/{project}/locations/{location}/securityProfileGroups/my-security-profile-group
  /// Must be specified if action = 'apply_security_profile_group' and cannot be specified for other actions.
  /// Security Profile Group and Firewall Policy Rule must be in the same scope.
  final pulumi.Input<String?>? securityProfileGroup,

  /// A list of forwarding rules to which this rule applies.
  /// This field allows you to control which load balancers get this rule.
  /// For example, the following are valid values:
  /// - https://www.googleapis.com/compute/v1/projects/project/global/forwardingRules/forwardingRule
  /// - https://www.googleapis.com/compute/v1/projects/project/regions/region/forwardingRules/forwardingRule
  /// - projects/project/global/forwardingRules/forwardingRule
  /// - projects/project/regions/region/forwardingRules/forwardingRule
  final pulumi.Input<List<String>?>? targetForwardingRules,

  /// A list of secure tags that controls which instances the firewall rule applies to.
  /// If targetSecureTag are specified, then the firewall rule applies only to instances in the VPC network that have one of those EFFECTIVE secure tags, if all the targetSecureTag are in INEFFECTIVE state, then this rule will be ignored.
  /// targetSecureTag may not be set at the same time as targetServiceAccounts. If neither targetServiceAccounts nor targetSecureTag are specified, the firewall rule applies to all instances on the specified network. Maximum number of target label tags allowed is 256.
  /// Structure is documented below.
  final pulumi.Input<List<RegionNetworkFirewallPolicyRuleTargetSecureTag>?>?
  targetSecureTags,

  /// A list of service accounts indicating the sets of instances that are applied with this rule.
  final pulumi.Input<List<String>?>? targetServiceAccounts,

  /// Target types of the firewall policy rule.
  /// Default value is INSTANCES.
  /// When targetType is INTERNAL_MANAGED_LB, targetForwardingRules must be set
  /// Possible values are: `INSTANCES`, `INTERNAL_MANAGED_LB`.
  final pulumi.Input<String?>? targetType,

  /// Boolean flag indicating if the traffic should be TLS decrypted.
  /// Can be set only if action = 'apply_security_profile_group' and cannot be set for other actions.
  final pulumi.Input<bool?>? tlsInspect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'direction': ?direction,
      'disabled': ?disabled,
      'enableLogging': ?enableLogging,
      'firewallPolicy': ?firewallPolicy,
      'kind': ?kind,
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            RegionNetworkFirewallPolicyRuleMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'priority': ?priority,
      'project': ?project,
      'region': ?region,
      'ruleName': ?ruleName,
      'ruleTupleCount': ?ruleTupleCount,
      'securityProfileGroup': ?securityProfileGroup,
      'targetForwardingRules': ?targetForwardingRules,
      'targetSecureTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionNetworkFirewallPolicyRuleTargetSecureTag>,
            List<Map<String, dynamic>>
          >(
            targetSecureTags,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkFirewallPolicyRuleTargetSecureTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetServiceAccounts': ?targetServiceAccounts,
      'targetType': ?targetType,
      'tlsInspect': ?tlsInspect,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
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
      firewallPolicy: pulumi.decodeOptionalInput(
        map['firewallPolicy'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        RegionNetworkFirewallPolicyRuleMatch.fromMap,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      ruleTupleCount: pulumi.decodeOptionalInput(
        map['ruleTupleCount'],
        pulumi.decodeInt,
      ),
      securityProfileGroup: pulumi.decodeOptionalInput(
        map['securityProfileGroup'],
        pulumi.decodeString,
      ),
      targetForwardingRules: pulumi.decodeOptionalInput(
        map['targetForwardingRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetSecureTags: pulumi.decodeOptionalInput(
        map['targetSecureTags'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionNetworkFirewallPolicyRuleTargetSecureTag.fromMap,
        ),
      ),
      targetServiceAccounts: pulumi.decodeOptionalInput(
        map['targetServiceAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
      tlsInspect: pulumi.decodeOptionalInput(
        map['tlsInspect'],
        pulumi.decodeBool,
      ),
    );
  }
}
