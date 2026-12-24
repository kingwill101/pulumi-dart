// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_policy_timeouts.dart';

/// {@template pulumi_dsql_cluster_policy_cluster_policy_args_doc}
/// The set of arguments for ClusterPolicy.
/// {@endtemplate}
/// {@macro pulumi_dsql_cluster_policy_cluster_policy_args_doc}
class const ClusterPolicyArgs({
  /// Whether to bypass the policy lockout safety check. Setting this value to `true` increases the risk that the cluster becomes unmanageable. Defaults to `false`.
  final pulumi.Input<bool?>? bypassPolicyLockoutSafetyCheck,

  /// Identifier of the Aurora DSQL Cluster.
  required final pulumi.Input<String> identifier,

  /// Resource-based policy document as JSON.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<ClusterPolicyTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassPolicyLockoutSafetyCheck': ?bypassPolicyLockoutSafetyCheck,
      'identifier': identifier,
      'policy': policy,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterPolicyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassPolicyLockoutSafetyCheck: pulumi.decodeOptionalInput(
        map['bypassPolicyLockoutSafetyCheck'],
        pulumi.decodeBool,
      ),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ClusterPolicyTimeouts.fromMap,
      ),
    );
  }
}
