// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_task_instance_pool.dart';
import 'capacity_task_instances_to_exclude.dart';
import 'capacity_task_timeouts.dart';

/// {@template pulumi_outposts_capacity_task_capacity_task_args_doc}
/// The set of arguments for CapacityTask.
/// {@endtemplate}
/// {@macro pulumi_outposts_capacity_task_capacity_task_args_doc}
class const CapacityTaskArgs({
  /// ID of a specific Outposts asset (hardware server) to target for the capacity task. If omitted, AWS selects an appropriate asset automatically. Discover valid asset IDs with the `aws.outposts.getAssets` data source. Changing this value forces a new resource.
  final pulumi.Input<String?>? assetId,

  /// One or more `instancePool` blocks defining the desired instance-type layout for the Outpost. See below. At least one block is required. Changing any value forces a new resource.
  final pulumi.Input<List<CapacityTaskInstancePool>?>? instancePools,

  /// Single `instancesToExclude` block specifying user-owned running instances that must not be stopped to free up capacity. See below. Note: AWS does not return this value via the Get/Describe API; after import, you must add the block back to your configuration manually — see Import.
  final pulumi.Input<CapacityTaskInstancesToExclude?>? instancesToExclude,

  /// ID of the Amazon Web Services Outposts order associated with the capacity task. Changing this value forces a new resource.
  final pulumi.Input<String?>? orderId,

  /// ID or ARN of the Outpost on which to run the capacity task. Both forms are accepted; the provider normalizes the value internally. Changing this value forces a new resource.
  required final pulumi.Input<String> outpostIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Action to take if running instances block the capacity task. Valid values are `WAIT_FOR_EVACUATION` and `FAIL_TASK`. Changing this value forces a new resource.
  final pulumi.Input<String?>? taskActionOnBlockingInstances,

  /// Configuration block with timeouts. See below.
  final pulumi.Input<CapacityTaskTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetId': ?assetId,
      'instancePools':
          ?pulumi.Input.mapOptionalInputValue<
            List<CapacityTaskInstancePool>,
            List<Map<String, dynamic>>
          >(
            instancePools,
            (value) =>
                pulumi.Input.encodeList<
                  CapacityTaskInstancePool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instancesToExclude':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityTaskInstancesToExclude,
            Map<String, dynamic>
          >(instancesToExclude, (value) => value.toMap()),
      'orderId': ?orderId,
      'outpostIdentifier': outpostIdentifier,
      'region': ?region,
      'taskActionOnBlockingInstances': ?taskActionOnBlockingInstances,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityTaskTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetId: pulumi.decodeOptionalInput(map['assetId'], pulumi.decodeString),
      instancePools: pulumi.decodeOptionalInput(
        map['instancePools'],
        (value) =>
            pulumi.decodeObjectList(value, CapacityTaskInstancePool.fromMap),
      ),
      instancesToExclude: pulumi.decodeOptionalObjectInput(
        map['instancesToExclude'],
        CapacityTaskInstancesToExclude.fromMap,
      ),
      orderId: pulumi.decodeOptionalInput(map['orderId'], pulumi.decodeString),
      outpostIdentifier: pulumi.decodeInput(
        map['outpostIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      taskActionOnBlockingInstances: pulumi.decodeOptionalInput(
        map['taskActionOnBlockingInstances'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CapacityTaskTimeouts.fromMap,
      ),
    );
  }
}
