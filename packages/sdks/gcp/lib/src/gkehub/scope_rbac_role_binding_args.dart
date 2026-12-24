// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_rbac_role_binding_role.dart';

/// {@template pulumi_gkehub_scope_rbac_role_binding_scope_rbac_role_binding_args_doc}
/// The set of arguments for ScopeRbacRoleBinding.
/// {@endtemplate}
/// {@macro pulumi_gkehub_scope_rbac_role_binding_scope_rbac_role_binding_args_doc}
class const ScopeRbacRoleBindingArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Principal that is be authorized in the cluster (at least of one the oneof
  /// is required). Updating one will unset the other automatically.
  /// group is the group, as seen by the kubernetes cluster.
  final pulumi.Input<String?>? group,

  /// Labels for this ScopeRBACRoleBinding.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Role to bind to the principal.
  /// Structure is documented below.
  required final pulumi.Input<ScopeRbacRoleBindingRole> role,

  /// Id of the scope
  required final pulumi.Input<String> scopeId,

  /// The client-provided identifier of the RBAC Role Binding.
  required final pulumi.Input<String> scopeRbacRoleBindingId,

  /// Principal that is be authorized in the cluster (at least of one the oneof
  /// is required). Updating one will unset the other automatically.
  /// user is the name of the user as seen by the kubernetes cluster, example
  /// "alice" or "alice@domain.tld"
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'group': ?group,
      'labels': ?labels,
      'project': ?project,
      'role':
          pulumi.Input.mapInputValue<
            ScopeRbacRoleBindingRole,
            Map<String, dynamic>
          >(role, (value) => value.toMap()),
      'scopeId': scopeId,
      'scopeRbacRoleBindingId': scopeRbacRoleBindingId,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeObjectInput(
        map['role'],
        ScopeRbacRoleBindingRole.fromMap,
      ),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
      scopeRbacRoleBindingId: pulumi.decodeInput(
        map['scopeRbacRoleBindingId'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
