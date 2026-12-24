// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_accesscontextmanager_v1beta_access_policy_accesscontextmanager_v1beta_args_doc}
/// The set of arguments for AccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_accesscontextmanager_v1beta_access_policy_accesscontextmanager_v1beta_args_doc}
class const AccessPolicyAccesscontextmanagerV1betaArgs({
  /// The parent of this `AccessPolicy` in the Cloud Resource Hierarchy. Currently immutable once created. Format: `organizations/{organization_id}`
  required final pulumi.Input<String> parent,

  /// Human readable title. Does not affect behavior.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parent': parent, 'title': title};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
