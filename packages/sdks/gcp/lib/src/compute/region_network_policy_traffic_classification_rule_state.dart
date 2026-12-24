// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_network_policy_traffic_classification_rule_action.dart';
import 'region_network_policy_traffic_classification_rule_match.dart';
import 'region_network_policy_traffic_classification_rule_target_secure_tag.dart';

/// Input properties used for looking up and filtering RegionNetworkPolicyTrafficClassificationRule resources.
class const RegionNetworkPolicyTrafficClassificationRuleState({
  /// The Action to perform when the client connection triggers the rule.
  /// Structure is documented below.
  final pulumi.Input<RegionNetworkPolicyTrafficClassificationRuleAction?>?
  action,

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

  /// Denotes whether the network policy rule is disabled.
  /// When set to true, the network policy rule is not enforced and traffic behaves as if it did not exist.
  /// If this is unspecified, the network policy rule will be enabled.
  final pulumi.Input<bool?>? disabled,

  /// Type of the resource. Alwayscompute#networkPolicyTrafficClassificationRule for network policy traffic classification rules
  final pulumi.Input<String?>? kind,

  /// A match condition that incoming traffic is evaluated against. If it evaluates to true, the corresponding 'action' is enforced.
  /// Structure is documented below.
  final pulumi.Input<RegionNetworkPolicyTrafficClassificationRuleMatch?>? match,

  /// The firewall policy of the resource.
  final pulumi.Input<String?>? networkPolicy,

  /// An integer indicating the priority of a rule in the list. The priority must be a positive value between 1 and 2147482647.
  /// The priority values from 2147482648 to 2147483647 (1000) are reserved for system default network policy rules.
  /// Rules are evaluated from highest to lowest priority where 1 is the highest priority and 2147483647 is the lowest priority.
  final pulumi.Input<int?>? priority,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The location of this resource.
  final pulumi.Input<String?>? region,

  /// An optional name for the rule. This field is not a unique identifier and can be updated.
  final pulumi.Input<String?>? ruleName,

  /// Calculation of the complexity of a single network policy rule.
  final pulumi.Input<int?>? ruleTupleCount,

  /// A list of secure tags that controls which instances the traffic classification rule applies to.
  /// If targetSecureTag are specified, then the traffic classification rule applies only to instances in the VPC network that have one of those EFFECTIVE secure tags, if all the targetSecureTag are in INEFFECTIVE state, then this rule will be ignored.
  /// targetSecureTag may not be set at the same time as targetServiceAccounts. If neither targetServiceAccounts nor targetSecureTag are specified, the firewall rule applies to all instances on the specified network. Maximum number of target label tags allowed is 256.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionNetworkPolicyTrafficClassificationRuleTargetSecureTag>?
  >?
  targetSecureTags,

  /// A list of service accounts indicating the sets of instances that are applied with this rule.
  final pulumi.Input<List<String>?>? targetServiceAccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            RegionNetworkPolicyTrafficClassificationRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disabled': ?disabled,
      'kind': ?kind,
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            RegionNetworkPolicyTrafficClassificationRuleMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'networkPolicy': ?networkPolicy,
      'priority': ?priority,
      'project': ?project,
      'region': ?region,
      'ruleName': ?ruleName,
      'ruleTupleCount': ?ruleTupleCount,
      'targetSecureTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionNetworkPolicyTrafficClassificationRuleTargetSecureTag>,
            List<Map<String, dynamic>>
          >(
            targetSecureTags,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkPolicyTrafficClassificationRuleTargetSecureTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetServiceAccounts': ?targetServiceAccounts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        RegionNetworkPolicyTrafficClassificationRuleAction.fromMap,
      ),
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
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        RegionNetworkPolicyTrafficClassificationRuleMatch.fromMap,
      ),
      networkPolicy: pulumi.decodeOptionalInput(
        map['networkPolicy'],
        pulumi.decodeString,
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
      targetSecureTags: pulumi.decodeOptionalInput(
        map['targetSecureTags'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionNetworkPolicyTrafficClassificationRuleTargetSecureTag.fromMap,
        ),
      ),
      targetServiceAccounts: pulumi.decodeOptionalInput(
        map['targetServiceAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
