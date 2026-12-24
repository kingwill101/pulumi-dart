// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_access_policy_args_doc}
/// The set of arguments for AccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_redis_access_policy_args_doc}
class const AccessPolicyArgs({
  /// The name of the access policy that is being added to the Redis cache.
  final pulumi.Input<String?>? accessPolicyName,

  /// The name of the Redis cache.
  required final pulumi.Input<String> cacheName,

  /// Permissions for the access policy. Learn how to configure permissions at https://aka.ms/redis/AADPreRequisites
  required final pulumi.Input<String> permissions,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyName': ?accessPolicyName,
      'cacheName': cacheName,
      'permissions': permissions,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyName: pulumi.decodeOptionalInput(
        map['accessPolicyName'],
        pulumi.decodeString,
      ),
      cacheName: pulumi.decodeInput(map['cacheName'], pulumi.decodeString),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
