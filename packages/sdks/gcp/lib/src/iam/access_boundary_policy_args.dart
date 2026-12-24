// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_boundary_policy_rule.dart';

/// {@template pulumi_iam_access_boundary_policy_access_boundary_policy_args_doc}
/// The set of arguments for AccessBoundaryPolicy.
/// {@endtemplate}
/// {@macro pulumi_iam_access_boundary_policy_access_boundary_policy_args_doc}
class const AccessBoundaryPolicyArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the rule.
  final pulumi.Input<String?>? displayName,

  /// The name of the policy.
  final pulumi.Input<String?>? name,

  /// The attachment point is identified by its URL-encoded full resource name.
  required final pulumi.Input<String> parent,

  /// Rules to be applied.
  /// Structure is documented below.
  required final pulumi.Input<List<AccessBoundaryPolicyRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'name': ?name,
      'parent': parent,
      'rules':
          pulumi.Input.mapInputValue<
            List<AccessBoundaryPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AccessBoundaryPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, AccessBoundaryPolicyRule.fromMap),
      ),
    );
  }
}
