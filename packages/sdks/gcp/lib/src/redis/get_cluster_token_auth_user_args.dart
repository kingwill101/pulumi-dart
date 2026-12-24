// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_get_cluster_token_auth_user_get_cluster_token_auth_user_args_doc}
/// Arguments for getClusterTokenAuthUser.
/// {@endtemplate}
/// {@macro pulumi_redis_get_cluster_token_auth_user_get_cluster_token_auth_user_args_doc}
class const GetClusterTokenAuthUserArgs({
  /// The name or resource ID of the Redis Cluster.
  required final pulumi.Input<String> cluster,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region in which the cluster belongs. If it is not provided, the provider region is used.
  final pulumi.Input<String?>? region,

  /// The unique ID of the token auth user. Can also be set to `"default"` to inspect the cluster's built-in default user.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster': cluster,
      'project': ?project,
      'region': ?region,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
