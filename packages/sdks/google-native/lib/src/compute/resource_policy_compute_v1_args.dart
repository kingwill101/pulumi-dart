// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_group_placement_policy_compute_v1.dart';
import 'resource_policy_instance_schedule_policy_compute_v1.dart';
import 'resource_policy_snapshot_schedule_policy_compute_v1.dart';

/// {@template pulumi_compute_v1_resource_policy_compute_v1_args_doc}
/// The set of arguments for ResourcePolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_resource_policy_compute_v1_args_doc}
class const ResourcePolicyComputeV1Args({
  final pulumi.Input<String?>? description,

  /// Resource policy for disk consistency groups.
  final pulumi.Input<Map<String, dynamic>?>? diskConsistencyGroupPolicy,

  /// Resource policy for instances for placement configuration.
  final pulumi.Input<ResourcePolicyGroupPlacementPolicyComputeV1?>?
  groupPlacementPolicy,

  /// Resource policy for scheduling instance operations.
  final pulumi.Input<ResourcePolicyInstanceSchedulePolicyComputeV1?>?
  instanceSchedulePolicy,

  /// The name of the resource, provided by the client when initially creating the resource. The resource name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Resource policy for persistent disks for creating snapshots.
  final pulumi.Input<ResourcePolicySnapshotSchedulePolicyComputeV1?>?
  snapshotSchedulePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'diskConsistencyGroupPolicy': ?diskConsistencyGroupPolicy,
      'groupPlacementPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyGroupPlacementPolicyComputeV1,
            Map<String, dynamic>
          >(groupPlacementPolicy, (value) => value.toMap()),
      'instanceSchedulePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyInstanceSchedulePolicyComputeV1,
            Map<String, dynamic>
          >(instanceSchedulePolicy, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'region': region,
      'requestId': ?requestId,
      'snapshotSchedulePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicyComputeV1,
            Map<String, dynamic>
          >(snapshotSchedulePolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diskConsistencyGroupPolicy: pulumi.decodeOptionalInput(
        map['diskConsistencyGroupPolicy'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      groupPlacementPolicy: pulumi.decodeOptionalObjectInput(
        map['groupPlacementPolicy'],
        ResourcePolicyGroupPlacementPolicyComputeV1.fromMap,
      ),
      instanceSchedulePolicy: pulumi.decodeOptionalObjectInput(
        map['instanceSchedulePolicy'],
        ResourcePolicyInstanceSchedulePolicyComputeV1.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      snapshotSchedulePolicy: pulumi.decodeOptionalObjectInput(
        map['snapshotSchedulePolicy'],
        ResourcePolicySnapshotSchedulePolicyComputeV1.fromMap,
      ),
    );
  }
}
