// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_policy_response_compute_v1.dart';
import 'instance_group_manager_actions_summary_response_compute_v1.dart';
import 'instance_group_manager_auto_healing_policy_response_compute_v1.dart';
import 'instance_group_manager_instance_lifecycle_policy_response_compute_v1.dart';
import 'instance_group_manager_status_response_compute_v1.dart';
import 'instance_group_manager_update_policy_response_compute_v1.dart';
import 'instance_group_manager_version_response_compute_v1.dart';
import 'named_port_response_compute_v1.dart';
import 'stateful_policy_response_compute_v1.dart';

/// Result data returned by getRegionInstanceGroupManager.
class const GetRegionInstanceGroupManagerComputeV1Result({
  /// The autohealing policy for this managed instance group. You can specify only one value.
  final List<InstanceGroupManagerAutoHealingPolicyResponseComputeV1>?
  autoHealingPolicies,

  /// The base instance name to use for instances in this group. The value must be 1-58 characters long. Instances are named by appending a hyphen and a random four-character string to the base instance name. The base instance name must comply with RFC1035.
  final String? baseInstanceName,

  /// The creation timestamp for this managed instance group in RFC3339 text format.
  final String? creationTimestamp,

  /// The list of instance actions and the number of instances in this managed instance group that are scheduled for each of those actions.
  final InstanceGroupManagerActionsSummaryResponseComputeV1? currentActions,

  /// An optional description of this resource.
  final String? description,

  /// Policy specifying the intended distribution of managed instances across zones in a regional managed instance group.
  final DistributionPolicyResponseComputeV1? distributionPolicy,

  /// Fingerprint of this resource. This field may be used in optimistic locking. It will be ignored when inserting an InstanceGroupManager. An up-to-date fingerprint must be provided in order to update the InstanceGroupManager, otherwise the request will fail with error 412 conditionNotMet. To see the latest fingerprint, make a get() request to retrieve an InstanceGroupManager.
  final String? fingerprint,

  /// The URL of the Instance Group resource.
  final String? instanceGroup,

  /// The repair policy for this managed instance group.
  final InstanceGroupManagerInstanceLifecyclePolicyResponseComputeV1?
  instanceLifecyclePolicy,

  /// The URL of the instance template that is specified for this managed instance group. The group uses this template to create all new instances in the managed instance group. The templates for existing instances in the group do not change unless you run recreateInstances, run applyUpdatesToInstances, or set the group's updatePolicy.type to PROACTIVE.
  final String? instanceTemplate,

  /// The resource type, which is always compute#instanceGroupManager for managed instance groups.
  final String? kind,

  /// Pagination behavior of the listManagedInstances API method for this managed instance group.
  final String? listManagedInstancesResults,

  /// The name of the managed instance group. The name must be 1-63 characters long, and comply with RFC1035.
  final String? name,

  /// Named ports configured for the Instance Groups complementary to this Instance Group Manager.
  final List<NamedPortResponseComputeV1>? namedPorts,

  /// The URL of the region where the managed instance group resides (for regional resources).
  final String? region,

  /// The URL for this managed instance group. The server defines this URL.
  final String? selfLink,

  /// Stateful configuration for this Instanced Group Manager
  final StatefulPolicyResponseComputeV1? statefulPolicy,

  /// The status of this managed instance group.
  final InstanceGroupManagerStatusResponseComputeV1? status,

  /// The URLs for all TargetPool resources to which instances in the instanceGroup field are added. The target pools automatically apply to all of the instances in the managed instance group.
  final List<String>? targetPools,

  /// The target number of running instances for this managed instance group. You can reduce this number by using the instanceGroupManager deleteInstances or abandonInstances methods. Resizing the group also changes this number.
  final int? targetSize,

  /// The update policy for this managed instance group.
  final InstanceGroupManagerUpdatePolicyResponseComputeV1? updatePolicy,

  /// Specifies the instance templates used by this managed instance group to create instances. Each version is defined by an instanceTemplate and a name. Every version can appear at most once per instance group. This field overrides the top-level instanceTemplate field. Read more about the relationships between these fields. Exactly one version must leave the targetSize field unset. That version will be applied to all remaining instances. For more information, read about canary updates.
  final List<InstanceGroupManagerVersionResponseComputeV1>? versions,

  /// The URL of a zone where the managed instance group is located (for zonal resources).
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoHealingPolicies': ?switch (autoHealingPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InstanceGroupManagerAutoHealingPolicyResponseComputeV1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'baseInstanceName': ?baseInstanceName,
      'creationTimestamp': ?creationTimestamp,
      'currentActions': ?currentActions?.toMap(),
      'description': ?description,
      'distributionPolicy': ?distributionPolicy?.toMap(),
      'fingerprint': ?fingerprint,
      'instanceGroup': ?instanceGroup,
      'instanceLifecyclePolicy': ?instanceLifecyclePolicy?.toMap(),
      'instanceTemplate': ?instanceTemplate,
      'kind': ?kind,
      'listManagedInstancesResults': ?listManagedInstancesResults,
      'name': ?name,
      'namedPorts': ?switch (namedPorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NamedPortResponseComputeV1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'selfLink': ?selfLink,
      'statefulPolicy': ?statefulPolicy?.toMap(),
      'status': ?status?.toMap(),
      'targetPools': ?targetPools,
      'targetSize': ?targetSize,
      'updatePolicy': ?updatePolicy?.toMap(),
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InstanceGroupManagerVersionResponseComputeV1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoHealingPolicies: pulumi.decodeOptional(
        map['autoHealingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerAutoHealingPolicyResponseComputeV1.fromMap,
        ),
      ),
      baseInstanceName: pulumi.decodeOptional(
        map['baseInstanceName'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      currentActions: pulumi.decodeNullableObject(
        map['currentActions'],
        InstanceGroupManagerActionsSummaryResponseComputeV1.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      distributionPolicy: pulumi.decodeNullableObject(
        map['distributionPolicy'],
        DistributionPolicyResponseComputeV1.fromMap,
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      instanceGroup: pulumi.decodeOptional(
        map['instanceGroup'],
        pulumi.decodeString,
      ),
      instanceLifecyclePolicy: pulumi.decodeNullableObject(
        map['instanceLifecyclePolicy'],
        InstanceGroupManagerInstanceLifecyclePolicyResponseComputeV1.fromMap,
      ),
      instanceTemplate: pulumi.decodeOptional(
        map['instanceTemplate'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      listManagedInstancesResults: pulumi.decodeOptional(
        map['listManagedInstancesResults'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namedPorts: pulumi.decodeOptional(
        map['namedPorts'],
        (value) =>
            pulumi.decodeObjectList(value, NamedPortResponseComputeV1.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      statefulPolicy: pulumi.decodeNullableObject(
        map['statefulPolicy'],
        StatefulPolicyResponseComputeV1.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        InstanceGroupManagerStatusResponseComputeV1.fromMap,
      ),
      targetPools: pulumi.decodeOptional(
        map['targetPools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetSize: pulumi.decodeOptional(map['targetSize'], pulumi.decodeInt),
      updatePolicy: pulumi.decodeNullableObject(
        map['updatePolicy'],
        InstanceGroupManagerUpdatePolicyResponseComputeV1.fromMap,
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerVersionResponseComputeV1.fromMap,
        ),
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
