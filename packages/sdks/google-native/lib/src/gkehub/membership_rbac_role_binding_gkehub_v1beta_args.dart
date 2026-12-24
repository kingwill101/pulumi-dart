// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_gkehub_v1beta.dart';

/// {@template pulumi_gkehub_v1beta_membership_rbac_role_binding_gkehub_v1beta_args_doc}
/// The set of arguments for MembershipRbacRoleBinding.
/// {@endtemplate}
/// {@macro pulumi_gkehub_v1beta_membership_rbac_role_binding_gkehub_v1beta_args_doc}
class const MembershipRbacRoleBindingGkehubV1betaArgs({
  /// group is the group, as seen by the kubernetes cluster.
  final pulumi.Input<String?>? group,

  /// Optional. Labels for this RBACRolebinding.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> membershipId,

  /// The resource name for the rbacrolebinding `projects/{project}/locations/{location}/scopes/{scope}/rbacrolebindings/{rbacrolebinding}` or `projects/{project}/locations/{location}/memberships/{membership}/rbacrolebindings/{rbacrolebinding}`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Required. Client chosen ID for the RBACRoleBinding. `rbacrolebinding_id` must be a valid RFC 1123 compliant DNS label: 1. At most 63 characters in length 2. It must consist of lower case alphanumeric characters or `-` 3. It must start and end with an alphanumeric character Which can be expressed as the regex: `[a-z0-9]([-a-z0-9]*[a-z0-9])?`, with a maximum length of 63 characters.
  required final pulumi.Input<String> rbacrolebindingId,

  /// Role to bind to the principal
  required final pulumi.Input<RoleGkehubV1beta> role,

  /// user is the name of the user as seen by the kubernetes cluster, example "alice" or "alice@domain.tld"
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'labels': ?labels,
      'location': ?location,
      'membershipId': membershipId,
      'name': ?name,
      'project': ?project,
      'rbacrolebindingId': rbacrolebindingId,
      'role':
          pulumi.Input.mapInputValue<RoleGkehubV1beta, Map<String, dynamic>>(
            role,
            (value) => value.toMap(),
          ),
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      membershipId: pulumi.decodeInput(
        map['membershipId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rbacrolebindingId: pulumi.decodeInput(
        map['rbacrolebindingId'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeObjectInput(map['role'], RoleGkehubV1beta.fromMap),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
