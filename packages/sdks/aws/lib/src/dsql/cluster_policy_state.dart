// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_policy_timeouts.dart';

/// Input properties used for looking up and filtering ClusterPolicy resources.
class const ClusterPolicyState({
  /// Whether to bypass the policy lockout safety check. Setting this value to `true` increases the risk that the cluster becomes unmanageable. Defaults to `false`.
  final pulumi.Input<bool?>? bypassPolicyLockoutSafetyCheck,

  /// Identifier of the Aurora DSQL Cluster.
  final pulumi.Input<String?>? identifier,

  /// Resource-based policy document as JSON.
  final pulumi.Input<String?>? policy,

  /// Version of the policy document.
  final pulumi.Input<String?>? policyVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<ClusterPolicyTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassPolicyLockoutSafetyCheck': ?bypassPolicyLockoutSafetyCheck,
      'identifier': ?identifier,
      'policy': ?policy,
      'policyVersion': ?policyVersion,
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
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      policyVersion: pulumi.decodeOptionalInput(
        map['policyVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ClusterPolicyTimeouts.fromMap,
      ),
    );
  }
}
