// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_network_firewall_policy_with_rules_predefined_rule.dart';
import 'region_network_firewall_policy_with_rules_rule.dart';

/// Input properties used for looking up and filtering RegionNetworkFirewallPolicyWithRules resources.
class const RegionNetworkFirewallPolicyWithRulesState({
  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// Fingerprint of the resource. This field is used internally during updates of this resource.
  final pulumi.Input<String?>? fingerprint,

  /// User-provided name of the Network firewall policy.
  /// The name should be unique in the project in which the firewall policy is created.
  /// The name must be 1-63 characters long, and comply with RFC1035. Specifically,
  /// the name must be 1-63 characters long and match the regular expression a-z?
  /// which means the first character must be a lowercase letter, and all following characters must be a dash,
  /// lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The unique identifier for the resource. This identifier is defined by the server.
  final pulumi.Input<String?>? networkFirewallPolicyId,

  /// Policy type is used to determine which resources (networks) the policy can be associated with.
  /// A policy can be associated with a network only if the network has the matching policyType in its network profile.
  /// Different policy types may support some of the Firewall Rules features.
  /// Possible values are: `VPC_POLICY`, `RDMA_ROCE_POLICY`, `RDMA_FALCON_POLICY`, `ULL_POLICY`.
  final pulumi.Input<String?>? policyType,

  /// A list of firewall policy pre-defined rules.
  /// Structure is documented below.
  final pulumi.Input<List<RegionNetworkFirewallPolicyWithRulesPredefinedRule>?>?
  predefinedRules,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region of this resource.
  final pulumi.Input<String?>? region,

  /// Total count of all firewall policy rule tuples. A firewall policy can not exceed a set number of tuples.
  final pulumi.Input<int?>? ruleTupleCount,

  /// A list of firewall policy rules.
  /// Structure is documented below.
  final pulumi.Input<List<RegionNetworkFirewallPolicyWithRulesRule>?>? rules,

  /// Server-defined URL for the resource.
  final pulumi.Input<String?>? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final pulumi.Input<String?>? selfLinkWithId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'fingerprint': ?fingerprint,
      'name': ?name,
      'networkFirewallPolicyId': ?networkFirewallPolicyId,
      'policyType': ?policyType,
      'predefinedRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionNetworkFirewallPolicyWithRulesPredefinedRule>,
            List<Map<String, dynamic>>
          >(
            predefinedRules,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkFirewallPolicyWithRulesPredefinedRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'region': ?region,
      'ruleTupleCount': ?ruleTupleCount,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionNetworkFirewallPolicyWithRulesRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkFirewallPolicyWithRulesRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkFirewallPolicyId: pulumi.decodeOptionalInput(
        map['networkFirewallPolicyId'],
        pulumi.decodeString,
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
      ),
      predefinedRules: pulumi.decodeOptionalInput(
        map['predefinedRules'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionNetworkFirewallPolicyWithRulesPredefinedRule.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleTupleCount: pulumi.decodeOptionalInput(
        map['ruleTupleCount'],
        pulumi.decodeInt,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionNetworkFirewallPolicyWithRulesRule.fromMap,
        ),
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      selfLinkWithId: pulumi.decodeOptionalInput(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
    );
  }
}
