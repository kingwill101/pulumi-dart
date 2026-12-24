// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_group_placement_policy_response.dart';
import 'resource_policy_instance_schedule_policy_response.dart';
import 'resource_policy_resource_status_response.dart';
import 'resource_policy_snapshot_schedule_policy_response.dart';
import 'resource_policy_vm_maintenance_policy_response.dart';

/// Result data returned by getResourcePolicy.
class const GetResourcePolicyResult({
  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,
  final String? description,

  /// Resource policy for disk consistency groups.
  final Map<String, dynamic>? diskConsistencyGroupPolicy,

  /// Resource policy for instances for placement configuration.
  final ResourcePolicyGroupPlacementPolicyResponse? groupPlacementPolicy,

  /// Resource policy for scheduling instance operations.
  final ResourcePolicyInstanceSchedulePolicyResponse? instanceSchedulePolicy,

  /// Type of the resource. Always compute#resource_policies for resource policies.
  final String? kind,

  /// The name of the resource, provided by the client when initially creating the resource. The resource name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,
  final String? region,

  /// The system status of the resource policy.
  final ResourcePolicyResourceStatusResponse? resourceStatus,

  /// Server-defined fully-qualified URL for this resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Resource policy for persistent disks for creating snapshots.
  final ResourcePolicySnapshotSchedulePolicyResponse? snapshotSchedulePolicy,

  /// The status of resource policy creation.
  final String? status,

  /// Resource policy applicable to VMs for infrastructure maintenance.
  final ResourcePolicyVmMaintenancePolicyResponse? vmMaintenancePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'diskConsistencyGroupPolicy': ?diskConsistencyGroupPolicy,
      'groupPlacementPolicy': ?groupPlacementPolicy?.toMap(),
      'instanceSchedulePolicy': ?instanceSchedulePolicy?.toMap(),
      'kind': ?kind,
      'name': ?name,
      'region': ?region,
      'resourceStatus': ?resourceStatus?.toMap(),
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'snapshotSchedulePolicy': ?snapshotSchedulePolicy?.toMap(),
      'status': ?status,
      'vmMaintenancePolicy': ?vmMaintenancePolicy?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      diskConsistencyGroupPolicy: pulumi.decodeOptional(
        map['diskConsistencyGroupPolicy'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      groupPlacementPolicy: pulumi.decodeNullableObject(
        map['groupPlacementPolicy'],
        ResourcePolicyGroupPlacementPolicyResponse.fromMap,
      ),
      instanceSchedulePolicy: pulumi.decodeNullableObject(
        map['instanceSchedulePolicy'],
        ResourcePolicyInstanceSchedulePolicyResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceStatus: pulumi.decodeNullableObject(
        map['resourceStatus'],
        ResourcePolicyResourceStatusResponse.fromMap,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      snapshotSchedulePolicy: pulumi.decodeNullableObject(
        map['snapshotSchedulePolicy'],
        ResourcePolicySnapshotSchedulePolicyResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      vmMaintenancePolicy: pulumi.decodeNullableObject(
        map['vmMaintenancePolicy'],
        ResourcePolicyVmMaintenancePolicyResponse.fromMap,
      ),
    );
  }
}
