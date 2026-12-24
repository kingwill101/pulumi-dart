// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_warm_pool_instance_reuse_policy.dart';

class const GetGroupWarmPool({
  /// List of instance reuse policy objects.
  required final pulumi.Input<List<GetGroupWarmPoolInstanceReusePolicy>>
  instanceReusePolicies,

  /// Total maximum number of instances that are allowed to be in the warm pool or in any state except Terminated for the Auto Scaling group.
  required final pulumi.Input<int> maxGroupPreparedCapacity,

  /// Minimum number of instances to maintain in the warm pool.
  required final pulumi.Input<int> minSize,

  /// Instance state to transition to after the lifecycle actions are complete.
  required final pulumi.Input<String> poolState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceReusePolicies':
          pulumi.Input.mapInputValue<
            List<GetGroupWarmPoolInstanceReusePolicy>,
            List<Map<String, dynamic>>
          >(
            instanceReusePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupWarmPoolInstanceReusePolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxGroupPreparedCapacity': maxGroupPreparedCapacity,
      'minSize': minSize,
      'poolState': poolState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceReusePolicies: pulumi.decodeInput(
        map['instanceReusePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupWarmPoolInstanceReusePolicy.fromMap,
        ),
      ),
      maxGroupPreparedCapacity: pulumi.decodeInput(
        map['maxGroupPreparedCapacity'],
        pulumi.decodeInt,
      ),
      minSize: pulumi.decodeInput(map['minSize'], pulumi.decodeInt),
      poolState: pulumi.decodeInput(map['poolState'], pulumi.decodeString),
    );
  }
}
