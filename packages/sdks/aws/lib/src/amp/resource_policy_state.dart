// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'resource_policy_timeouts.dart';

/// Input properties used for looking up and filtering ResourcePolicy resources.
class ResourcePolicyState {
  /// JSON policy document to use as the resource-based policy. This policy defines the permissions that other AWS accounts or services have to access your workspace.
  final pulumi.Input<String?>? policyDocument;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Revision ID of the resource-based policy. When set, it is used for optimistic concurrency so a change is applied only if it matches the policy's current revision. If omitted, it is computed and exported after apply.
  final pulumi.Input<String?>? revisionId;
  final pulumi.Input<ResourcePolicyTimeouts?>? timeouts;
  /// ID of the workspace to attach the resource-based policy to.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? workspaceId;

  /// Creates a new [ResourcePolicyState].
  /// [policyDocument] JSON policy document to use as the resource-based policy. This policy defines the permissions that other AWS accounts or services have to access your workspace.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [revisionId] Revision ID of the resource-based policy. When set, it is used for optimistic concurrency so a change is applied only if it matches the policy's current revision. If omitted, it is computed and exported after apply.
  /// [timeouts] Optional.
  /// [workspaceId] ID of the workspace to attach the resource-based policy to.
  const ResourcePolicyState({
    this.policyDocument,
    this.region,
    this.revisionId,
    this.timeouts,
    this.workspaceId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyDocument': ?policyDocument,
      'region': ?region,
      'revisionId': ?revisionId,
      'timeouts': ?pulumi.Input.mapOptionalInputValue<ResourcePolicyTimeouts, Map<String, dynamic>>(timeouts, (value) => value.toMap()),
      'workspaceId': ?workspaceId,
    };
  }

  factory ResourcePolicyState.fromMap(Map<String, dynamic> map) {
    return ResourcePolicyState(
      policyDocument: (() { final guardedValue = map['policyDocument']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      revisionId: (() { final guardedValue = map['revisionId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      timeouts: (() { final guardedValue = map['timeouts']; if (guardedValue == null) return null; return pulumi.Input.fromValue(ResourcePolicyTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      workspaceId: (() { final guardedValue = map['workspaceId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
