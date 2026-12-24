// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudidentity_get_group_transitive_memberships_get_group_transitive_memberships_args_doc}
/// Arguments for getGroupTransitiveMemberships.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_get_group_transitive_memberships_get_group_transitive_memberships_args_doc}
class const GetGroupTransitiveMembershipsArgs({
  /// The parent Group resource to search transitive memberships in. Must be of the form groups/{group_id}.
  required final pulumi.Input<String> group,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'group': group};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(group: pulumi.decodeInput(map['group'], pulumi.decodeString));
  }
}
