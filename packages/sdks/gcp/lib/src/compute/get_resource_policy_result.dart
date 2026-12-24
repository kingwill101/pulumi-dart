// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_policy_disk_consistency_group_policy.dart';
import 'get_resource_policy_group_placement_policy.dart';
import 'get_resource_policy_instance_schedule_policy.dart';
import 'get_resource_policy_snapshot_schedule_policy.dart';
import 'get_resource_policy_workload_policy.dart';

/// Result data returned by getResourcePolicy.
class const GetResourcePolicyResult({
  final String? deletionPolicy,

  /// Description of this Resource Policy.
  final String? description,
  final List<GetResourcePolicyDiskConsistencyGroupPolicy>?
  diskConsistencyGroupPolicies,
  final List<GetResourcePolicyGroupPlacementPolicy>? groupPlacementPolicies,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetResourcePolicyInstanceSchedulePolicy>? instanceSchedulePolicies,
  final String? name,
  final String? project,
  final String? region,

  /// The URI of the resource.
  final String? selfLink,
  final List<GetResourcePolicySnapshotSchedulePolicy>? snapshotSchedulePolicies,
  final List<GetResourcePolicyWorkloadPolicy>? workloadPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'diskConsistencyGroupPolicies': ?switch (diskConsistencyGroupPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourcePolicyDiskConsistencyGroupPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'groupPlacementPolicies': ?switch (groupPlacementPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourcePolicyGroupPlacementPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceSchedulePolicies': ?switch (instanceSchedulePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourcePolicyInstanceSchedulePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'project': ?project,
      'region': ?region,
      'selfLink': ?selfLink,
      'snapshotSchedulePolicies': ?switch (snapshotSchedulePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourcePolicySnapshotSchedulePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'workloadPolicies': ?switch (workloadPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourcePolicyWorkloadPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      diskConsistencyGroupPolicies: pulumi.decodeOptional(
        map['diskConsistencyGroupPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicyDiskConsistencyGroupPolicy.fromMap,
        ),
      ),
      groupPlacementPolicies: pulumi.decodeOptional(
        map['groupPlacementPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicyGroupPlacementPolicy.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceSchedulePolicies: pulumi.decodeOptional(
        map['instanceSchedulePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicyInstanceSchedulePolicy.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      snapshotSchedulePolicies: pulumi.decodeOptional(
        map['snapshotSchedulePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicySnapshotSchedulePolicy.fromMap,
        ),
      ),
      workloadPolicies: pulumi.decodeOptional(
        map['workloadPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicyWorkloadPolicy.fromMap,
        ),
      ),
    );
  }
}
