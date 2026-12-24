// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduling_policy_fair_share_policy.dart';

/// {@template pulumi_batch_scheduling_policy_scheduling_policy_args_doc}
/// The set of arguments for SchedulingPolicy.
/// {@endtemplate}
/// {@macro pulumi_batch_scheduling_policy_scheduling_policy_args_doc}
class const SchedulingPolicyArgs({
  /// Fair share scheduling policy details. The `fairSharePolicy` block is documented below.
  final pulumi.Input<SchedulingPolicyFairSharePolicy?>? fairSharePolicy,

  /// Name of the scheduling policy.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fairSharePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingPolicyFairSharePolicy,
            Map<String, dynamic>
          >(fairSharePolicy, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fairSharePolicy: pulumi.decodeOptionalObjectInput(
        map['fairSharePolicy'],
        SchedulingPolicyFairSharePolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
