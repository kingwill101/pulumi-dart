// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_get_cluster_acl_policy_get_cluster_acl_policy_args_doc}
/// Arguments for getClusterAclPolicy.
/// {@endtemplate}
/// {@macro pulumi_redis_get_cluster_acl_policy_get_cluster_acl_policy_args_doc}
class const GetClusterAclPolicyArgs({
  /// The logical name of the ACL Policy in the customer project.
  required final pulumi.Input<String> aclPolicyId,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclPolicyId': aclPolicyId,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclPolicyId: pulumi.decodeInput(map['aclPolicyId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
