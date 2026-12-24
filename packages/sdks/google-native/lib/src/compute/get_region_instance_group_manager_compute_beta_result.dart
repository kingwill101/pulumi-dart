// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_policy_response_compute_beta.dart';
import 'instance_group_manager_actions_summary_response_compute_beta.dart';
import 'instance_group_manager_all_instances_config_response_compute_beta.dart';
import 'instance_group_manager_auto_healing_policy_response_compute_beta.dart';
import 'instance_group_manager_instance_flexibility_policy_response_compute_beta.dart';
import 'instance_group_manager_instance_lifecycle_policy_response_compute_beta.dart';
import 'instance_group_manager_standby_policy_response_compute_beta.dart';
import 'instance_group_manager_status_response_compute_beta.dart';
import 'instance_group_manager_update_policy_response_compute_beta.dart';
import 'instance_group_manager_version_response_compute_beta.dart';
import 'named_port_response_compute_beta.dart';
import 'stateful_policy_response_compute_beta.dart';

/// Result data returned by getRegionInstanceGroupManager.
class const GetRegionInstanceGroupManagerComputeBetaResult({
  /// Specifies configuration that overrides the instance template configuration for the group.
  final InstanceGroupManagerAllInstancesConfigResponseComputeBeta?
  allInstancesConfig,

  /// The autohealing policy for this managed instance group. You can specify only one value.
  final List<InstanceGroupManagerAutoHealingPolicyResponseComputeBeta>?
  autoHealingPolicies,

  /// The base instance name to use for instances in this group. The value must be 1-58 characters long. Instances are named by appending a hyphen and a random four-character string to the base instance name. The base instance name must comply with RFC1035.
  final String? baseInstanceName,

  /// The creation timestamp for this managed instance group in RFC3339 text format.
  final String? creationTimestamp,

  /// The list of instance actions and the number of instances in this managed instance group that are scheduled for each of those actions.
  final InstanceGroupManagerActionsSummaryResponseComputeBeta? currentActions,

  /// An optional description of this resource.
  final String? description,

  /// Policy specifying the intended distribution of managed instances across zones in a regional managed instance group.
  final DistributionPolicyResponseComputeBeta? distributionPolicy,

  /// The action to perform in case of zone failure. Only one value is supported, NO_FAILOVER. The default is NO_FAILOVER.
  final String? failoverAction,

  /// Fingerprint of this resource. This field may be used in optimistic locking. It will be ignored when inserting an InstanceGroupManager. An up-to-date fingerprint must be provided in order to update the InstanceGroupManager, otherwise the request will fail with error 412 conditionNotMet. To see the latest fingerprint, make a get() request to retrieve an InstanceGroupManager.
  final String? fingerprint,

  /// Instance flexibility allowing MIG to create VMs from multiple types of machines. Instance flexibility configuration on MIG overrides instance template configuration.
  final InstanceGroupManagerInstanceFlexibilityPolicyResponseComputeBeta?
  instanceFlexibilityPolicy,

  /// The URL of the Instance Group resource.
  final String? instanceGroup,

  /// The repair policy for this managed instance group.
  final InstanceGroupManagerInstanceLifecyclePolicyResponseComputeBeta?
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
  final List<NamedPortResponseComputeBeta>? namedPorts,

  /// The URL of the region where the managed instance group resides (for regional resources).
  final String? region,

  /// The URL for this managed instance group. The server defines this URL.
  final String? selfLink,

  /// The service account to be used as credentials for all operations performed by the managed instance group on instances. The service accounts needs all permissions required to create and delete instances. By default, the service account {projectNumber}@cloudservices.gserviceaccount.com is used.
  final String? serviceAccount,

  /// Standby policy for stopped and suspended instances.
  final InstanceGroupManagerStandbyPolicyResponseComputeBeta? standbyPolicy,

  /// Stateful configuration for this Instanced Group Manager
  final StatefulPolicyResponseComputeBeta? statefulPolicy,

  /// The status of this managed instance group.
  final InstanceGroupManagerStatusResponseComputeBeta? status,

  /// The URLs for all TargetPool resources to which instances in the instanceGroup field are added. The target pools automatically apply to all of the instances in the managed instance group.
  final List<String>? targetPools,

  /// The target number of running instances for this managed instance group. You can reduce this number by using the instanceGroupManager deleteInstances or abandonInstances methods. Resizing the group also changes this number.
  final int? targetSize,

  /// The target number of stopped instances for this managed instance group. This number changes when you: - Stop instance using the stopInstances method or start instances using the startInstances method. - Manually change the targetStoppedSize using the update method.
  final int? targetStoppedSize,

  /// The target number of suspended instances for this managed instance group. This number changes when you: - Suspend instance using the suspendInstances method or resume instances using the resumeInstances method. - Manually change the targetSuspendedSize using the update method.
  final int? targetSuspendedSize,

  /// The update policy for this managed instance group.
  final InstanceGroupManagerUpdatePolicyResponseComputeBeta? updatePolicy,

  /// Specifies the instance templates used by this managed instance group to create instances. Each version is defined by an instanceTemplate and a name. Every version can appear at most once per instance group. This field overrides the top-level instanceTemplate field. Read more about the relationships between these fields. Exactly one version must leave the targetSize field unset. That version will be applied to all remaining instances. For more information, read about canary updates.
  final List<InstanceGroupManagerVersionResponseComputeBeta>? versions,

  /// The URL of a zone where the managed instance group is located (for zonal resources).
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInstancesConfig': ?allInstancesConfig?.toMap(),
      'autoHealingPolicies': ?switch (autoHealingPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InstanceGroupManagerAutoHealingPolicyResponseComputeBeta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'baseInstanceName': ?baseInstanceName,
      'creationTimestamp': ?creationTimestamp,
      'currentActions': ?currentActions?.toMap(),
      'description': ?description,
      'distributionPolicy': ?distributionPolicy?.toMap(),
      'failoverAction': ?failoverAction,
      'fingerprint': ?fingerprint,
      'instanceFlexibilityPolicy': ?instanceFlexibilityPolicy?.toMap(),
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
            NamedPortResponseComputeBeta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'selfLink': ?selfLink,
      'serviceAccount': ?serviceAccount,
      'standbyPolicy': ?standbyPolicy?.toMap(),
      'statefulPolicy': ?statefulPolicy?.toMap(),
      'status': ?status?.toMap(),
      'targetPools': ?targetPools,
      'targetSize': ?targetSize,
      'targetStoppedSize': ?targetStoppedSize,
      'targetSuspendedSize': ?targetSuspendedSize,
      'updatePolicy': ?updatePolicy?.toMap(),
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InstanceGroupManagerVersionResponseComputeBeta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInstancesConfig: pulumi.decodeNullableObject(
        map['allInstancesConfig'],
        InstanceGroupManagerAllInstancesConfigResponseComputeBeta.fromMap,
      ),
      autoHealingPolicies: pulumi.decodeOptional(
        map['autoHealingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerAutoHealingPolicyResponseComputeBeta.fromMap,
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
        InstanceGroupManagerActionsSummaryResponseComputeBeta.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      distributionPolicy: pulumi.decodeNullableObject(
        map['distributionPolicy'],
        DistributionPolicyResponseComputeBeta.fromMap,
      ),
      failoverAction: pulumi.decodeOptional(
        map['failoverAction'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      instanceFlexibilityPolicy: pulumi.decodeNullableObject(
        map['instanceFlexibilityPolicy'],
        InstanceGroupManagerInstanceFlexibilityPolicyResponseComputeBeta
            .fromMap,
      ),
      instanceGroup: pulumi.decodeOptional(
        map['instanceGroup'],
        pulumi.decodeString,
      ),
      instanceLifecyclePolicy: pulumi.decodeNullableObject(
        map['instanceLifecyclePolicy'],
        InstanceGroupManagerInstanceLifecyclePolicyResponseComputeBeta.fromMap,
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
        (value) => pulumi.decodeObjectList(
          value,
          NamedPortResponseComputeBeta.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      standbyPolicy: pulumi.decodeNullableObject(
        map['standbyPolicy'],
        InstanceGroupManagerStandbyPolicyResponseComputeBeta.fromMap,
      ),
      statefulPolicy: pulumi.decodeNullableObject(
        map['statefulPolicy'],
        StatefulPolicyResponseComputeBeta.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        InstanceGroupManagerStatusResponseComputeBeta.fromMap,
      ),
      targetPools: pulumi.decodeOptional(
        map['targetPools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetSize: pulumi.decodeOptional(map['targetSize'], pulumi.decodeInt),
      targetStoppedSize: pulumi.decodeOptional(
        map['targetStoppedSize'],
        pulumi.decodeInt,
      ),
      targetSuspendedSize: pulumi.decodeOptional(
        map['targetSuspendedSize'],
        pulumi.decodeInt,
      ),
      updatePolicy: pulumi.decodeNullableObject(
        map['updatePolicy'],
        InstanceGroupManagerUpdatePolicyResponseComputeBeta.fromMap,
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerVersionResponseComputeBeta.fromMap,
        ),
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
