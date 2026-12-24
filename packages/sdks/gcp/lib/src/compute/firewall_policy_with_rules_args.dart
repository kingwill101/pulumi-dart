// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_with_rules_rule.dart';

/// {@template pulumi_compute_firewall_policy_with_rules_firewall_policy_with_rules_args_doc}
/// The set of arguments for FirewallPolicyWithRules.
/// {@endtemplate}
/// {@macro pulumi_compute_firewall_policy_with_rules_firewall_policy_with_rules_args_doc}
class const FirewallPolicyWithRulesArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// The parent of this FirewallPolicy in the Cloud Resource Hierarchy.
  /// Format: organizations/{organization_id} or folders/{folder_id}
  required final pulumi.Input<String> parent,

  /// A list of firewall policy rules.
  /// Structure is documented below.
  required final pulumi.Input<List<FirewallPolicyWithRulesRule>> rules,

  /// A textual name of the security policy.
  required final pulumi.Input<String> shortName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'parent': parent,
      'rules':
          pulumi.Input.mapInputValue<
            List<FirewallPolicyWithRulesRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyWithRulesRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'shortName': shortName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, FirewallPolicyWithRulesRule.fromMap),
      ),
      shortName: pulumi.decodeInput(map['shortName'], pulumi.decodeString),
    );
  }
}
