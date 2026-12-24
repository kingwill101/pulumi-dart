// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_group_manager_all_instances_config.dart';
import 'get_region_instance_group_manager_auto_healing_policy.dart';
import 'get_region_instance_group_manager_instance_flexibility_policy.dart';
import 'get_region_instance_group_manager_instance_lifecycle_policy.dart';
import 'get_region_instance_group_manager_named_port.dart';
import 'get_region_instance_group_manager_param.dart';
import 'get_region_instance_group_manager_resource_policy.dart';
import 'get_region_instance_group_manager_standby_policy.dart';
import 'get_region_instance_group_manager_stateful_disk.dart';
import 'get_region_instance_group_manager_stateful_external_ip.dart';
import 'get_region_instance_group_manager_stateful_internal_ip.dart';
import 'get_region_instance_group_manager_status.dart';
import 'get_region_instance_group_manager_target_size_policy.dart';
import 'get_region_instance_group_manager_update_policy.dart';
import 'get_region_instance_group_manager_version.dart';

/// Result data returned by getRegionInstanceGroupManager.
class const GetRegionInstanceGroupManagerResult({
  final List<GetRegionInstanceGroupManagerAllInstancesConfig>?
  allInstancesConfigs,
  final List<GetRegionInstanceGroupManagerAutoHealingPolicy>?
  autoHealingPolicies,
  final String? baseInstanceName,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final String? distributionPolicyTargetShape,
  final List<String>? distributionPolicyZones,
  final String? fingerprint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetRegionInstanceGroupManagerInstanceFlexibilityPolicy>?
  instanceFlexibilityPolicies,
  final String? instanceGroup,
  final int? instanceGroupManagerId,
  final List<GetRegionInstanceGroupManagerInstanceLifecyclePolicy>?
  instanceLifecyclePolicies,
  final String? listManagedInstancesResults,
  final String? name,
  final List<GetRegionInstanceGroupManagerNamedPort>? namedPorts,
  final List<GetRegionInstanceGroupManagerParam>? params,
  final String? project,
  final String? region,
  final List<GetRegionInstanceGroupManagerResourcePolicy>? resourcePolicies,
  final String? selfLink,
  final String? serviceAccount,
  final List<GetRegionInstanceGroupManagerStandbyPolicy>? standbyPolicies,
  final List<GetRegionInstanceGroupManagerStatefulDisk>? statefulDisks,
  final List<GetRegionInstanceGroupManagerStatefulExternalIp>?
  statefulExternalIps,
  final List<GetRegionInstanceGroupManagerStatefulInternalIp>?
  statefulInternalIps,
  final List<GetRegionInstanceGroupManagerStatus>? statuses,
  final List<String>? targetPools,
  final int? targetSize,
  final List<GetRegionInstanceGroupManagerTargetSizePolicy>? targetSizePolicies,
  final int? targetStoppedSize,
  final int? targetSuspendedSize,
  final List<GetRegionInstanceGroupManagerUpdatePolicy>? updatePolicies,
  final List<GetRegionInstanceGroupManagerVersion>? versions,
  final bool? waitForInstances,
  final String? waitForInstancesStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInstancesConfigs': ?switch (allInstancesConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerAllInstancesConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autoHealingPolicies': ?switch (autoHealingPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerAutoHealingPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'baseInstanceName': ?baseInstanceName,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'distributionPolicyTargetShape': ?distributionPolicyTargetShape,
      'distributionPolicyZones': ?distributionPolicyZones,
      'fingerprint': ?fingerprint,
      'id': ?id,
      'instanceFlexibilityPolicies': ?switch (instanceFlexibilityPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerInstanceFlexibilityPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instanceGroup': ?instanceGroup,
      'instanceGroupManagerId': ?instanceGroupManagerId,
      'instanceLifecyclePolicies': ?switch (instanceLifecyclePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerInstanceLifecyclePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'listManagedInstancesResults': ?listManagedInstancesResults,
      'name': ?name,
      'namedPorts': ?switch (namedPorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerNamedPort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerParam,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'region': ?region,
      'resourcePolicies': ?switch (resourcePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerResourcePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'serviceAccount': ?serviceAccount,
      'standbyPolicies': ?switch (standbyPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerStandbyPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statefulDisks': ?switch (statefulDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerStatefulDisk,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statefulExternalIps': ?switch (statefulExternalIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerStatefulExternalIp,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statefulInternalIps': ?switch (statefulInternalIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerStatefulInternalIp,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'targetPools': ?targetPools,
      'targetSize': ?targetSize,
      'targetSizePolicies': ?switch (targetSizePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerTargetSizePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'targetStoppedSize': ?targetStoppedSize,
      'targetSuspendedSize': ?targetSuspendedSize,
      'updatePolicies': ?switch (updatePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerUpdatePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupManagerVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'waitForInstances': ?waitForInstances,
      'waitForInstancesStatus': ?waitForInstancesStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInstancesConfigs: pulumi.decodeOptional(
        map['allInstancesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerAllInstancesConfig.fromMap,
        ),
      ),
      autoHealingPolicies: pulumi.decodeOptional(
        map['autoHealingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerAutoHealingPolicy.fromMap,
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
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      distributionPolicyTargetShape: pulumi.decodeOptional(
        map['distributionPolicyTargetShape'],
        pulumi.decodeString,
      ),
      distributionPolicyZones: pulumi.decodeOptional(
        map['distributionPolicyZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceFlexibilityPolicies: pulumi.decodeOptional(
        map['instanceFlexibilityPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerInstanceFlexibilityPolicy.fromMap,
        ),
      ),
      instanceGroup: pulumi.decodeOptional(
        map['instanceGroup'],
        pulumi.decodeString,
      ),
      instanceGroupManagerId: pulumi.decodeOptional(
        map['instanceGroupManagerId'],
        pulumi.decodeInt,
      ),
      instanceLifecyclePolicies: pulumi.decodeOptional(
        map['instanceLifecyclePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerInstanceLifecyclePolicy.fromMap,
        ),
      ),
      listManagedInstancesResults: pulumi.decodeOptional(
        map['listManagedInstancesResults'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namedPorts: pulumi.decodeOptional(
        map['namedPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerNamedPort.fromMap,
        ),
      ),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerParam.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourcePolicies: pulumi.decodeOptional(
        map['resourcePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerResourcePolicy.fromMap,
        ),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      standbyPolicies: pulumi.decodeOptional(
        map['standbyPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerStandbyPolicy.fromMap,
        ),
      ),
      statefulDisks: pulumi.decodeOptional(
        map['statefulDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerStatefulDisk.fromMap,
        ),
      ),
      statefulExternalIps: pulumi.decodeOptional(
        map['statefulExternalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerStatefulExternalIp.fromMap,
        ),
      ),
      statefulInternalIps: pulumi.decodeOptional(
        map['statefulInternalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerStatefulInternalIp.fromMap,
        ),
      ),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerStatus.fromMap,
        ),
      ),
      targetPools: pulumi.decodeOptional(
        map['targetPools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetSize: pulumi.decodeOptional(map['targetSize'], pulumi.decodeInt),
      targetSizePolicies: pulumi.decodeOptional(
        map['targetSizePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerTargetSizePolicy.fromMap,
        ),
      ),
      targetStoppedSize: pulumi.decodeOptional(
        map['targetStoppedSize'],
        pulumi.decodeInt,
      ),
      targetSuspendedSize: pulumi.decodeOptional(
        map['targetSuspendedSize'],
        pulumi.decodeInt,
      ),
      updatePolicies: pulumi.decodeOptional(
        map['updatePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerUpdatePolicy.fromMap,
        ),
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerVersion.fromMap,
        ),
      ),
      waitForInstances: pulumi.decodeOptional(
        map['waitForInstances'],
        pulumi.decodeBool,
      ),
      waitForInstancesStatus: pulumi.decodeOptional(
        map['waitForInstancesStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
