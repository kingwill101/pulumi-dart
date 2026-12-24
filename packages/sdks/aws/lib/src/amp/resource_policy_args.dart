// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_timeouts.dart';

/// {@template pulumi_amp_resource_policy_resource_policy_args_doc}
/// The set of arguments for ResourcePolicy.
/// {@endtemplate}
/// {@macro pulumi_amp_resource_policy_resource_policy_args_doc}
class const ResourcePolicyArgs({
  /// JSON policy document to use as the resource-based policy. This policy defines the permissions that other AWS accounts or services have to access your workspace.
  required final pulumi.Input<String> policyDocument,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Revision ID of the resource-based policy. When set, it is used for optimistic concurrency so a change is applied only if it matches the policy's current revision. If omitted, it is computed and exported after apply.
  final pulumi.Input<String?>? revisionId,
  final pulumi.Input<ResourcePolicyTimeouts?>? timeouts,

  /// ID of the workspace to attach the resource-based policy to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyDocument': policyDocument,
      'region': ?region,
      'revisionId': ?revisionId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyDocument: pulumi.decodeInput(
        map['policyDocument'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ResourcePolicyTimeouts.fromMap,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
