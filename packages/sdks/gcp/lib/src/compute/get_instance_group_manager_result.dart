// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_group_manager_all_instances_config.dart';
import 'get_instance_group_manager_auto_healing_policy.dart';
import 'get_instance_group_manager_instance_lifecycle_policy.dart';
import 'get_instance_group_manager_named_port.dart';
import 'get_instance_group_manager_param.dart';
import 'get_instance_group_manager_resource_policy.dart';
import 'get_instance_group_manager_standby_policy.dart';
import 'get_instance_group_manager_stateful_disk.dart';
import 'get_instance_group_manager_stateful_external_ip.dart';
import 'get_instance_group_manager_stateful_internal_ip.dart';
import 'get_instance_group_manager_status.dart';
import 'get_instance_group_manager_target_size_policy.dart';
import 'get_instance_group_manager_update_policy.dart';
import 'get_instance_group_manager_version.dart';

/// Result data returned by getInstanceGroupManager.
class const GetInstanceGroupManagerResult({
  final List<GetInstanceGroupManagerAllInstancesConfig>? allInstancesConfigs,
  final List<GetInstanceGroupManagerAutoHealingPolicy>? autoHealingPolicies,
  final String? baseInstanceName,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final String? fingerprint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceGroup,
  final int? instanceGroupManagerId,
  final List<GetInstanceGroupManagerInstanceLifecyclePolicy>?
  instanceLifecyclePolicies,
  final String? listManagedInstancesResults,
  final String? name,
  final List<GetInstanceGroupManagerNamedPort>? namedPorts,
  final String? operation,
  final List<GetInstanceGroupManagerParam>? params,
  final String? project,
  final List<GetInstanceGroupManagerResourcePolicy>? resourcePolicies,
  final String? selfLink,
  final String? serviceAccount,
  final List<GetInstanceGroupManagerStandbyPolicy>? standbyPolicies,
  final List<GetInstanceGroupManagerStatefulDisk>? statefulDisks,
  final List<GetInstanceGroupManagerStatefulExternalIp>? statefulExternalIps,
  final List<GetInstanceGroupManagerStatefulInternalIp>? statefulInternalIps,
  final List<GetInstanceGroupManagerStatus>? statuses,
  final List<String>? targetPools,
  final int? targetSize,
  final List<GetInstanceGroupManagerTargetSizePolicy>? targetSizePolicies,
  final int? targetStoppedSize,
  final int? targetSuspendedSize,
  final List<GetInstanceGroupManagerUpdatePolicy>? updatePolicies,
  final List<GetInstanceGroupManagerVersion>? versions,
  final bool? waitForInstances,
  final String? waitForInstancesStatus,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInstancesConfigs': ?switch (allInstancesConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerAllInstancesConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autoHealingPolicies': ?switch (autoHealingPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerAutoHealingPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'baseInstanceName': ?baseInstanceName,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'fingerprint': ?fingerprint,
      'id': ?id,
      'instanceGroup': ?instanceGroup,
      'instanceGroupManagerId': ?instanceGroupManagerId,
      'instanceLifecyclePolicies': ?switch (instanceLifecyclePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerInstanceLifecyclePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'listManagedInstancesResults': ?listManagedInstancesResults,
      'name': ?name,
      'namedPorts': ?switch (namedPorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerNamedPort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'operation': ?operation,
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerParam,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'resourcePolicies': ?switch (resourcePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerResourcePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'serviceAccount': ?serviceAccount,
      'standbyPolicies': ?switch (standbyPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerStandbyPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statefulDisks': ?switch (statefulDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerStatefulDisk,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statefulExternalIps': ?switch (statefulExternalIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerStatefulExternalIp,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statefulInternalIps': ?switch (statefulInternalIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerStatefulInternalIp,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'targetPools': ?targetPools,
      'targetSize': ?targetSize,
      'targetSizePolicies': ?switch (targetSizePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerTargetSizePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'targetStoppedSize': ?targetStoppedSize,
      'targetSuspendedSize': ?targetSuspendedSize,
      'updatePolicies': ?switch (updatePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerUpdatePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupManagerVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'waitForInstances': ?waitForInstances,
      'waitForInstancesStatus': ?waitForInstancesStatus,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInstancesConfigs: pulumi.decodeOptional(
        map['allInstancesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerAllInstancesConfig.fromMap,
        ),
      ),
      autoHealingPolicies: pulumi.decodeOptional(
        map['autoHealingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerAutoHealingPolicy.fromMap,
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
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
          GetInstanceGroupManagerInstanceLifecyclePolicy.fromMap,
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
          GetInstanceGroupManagerNamedPort.fromMap,
        ),
      ),
      operation: pulumi.decodeOptional(map['operation'], pulumi.decodeString),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerParam.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      resourcePolicies: pulumi.decodeOptional(
        map['resourcePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerResourcePolicy.fromMap,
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
          GetInstanceGroupManagerStandbyPolicy.fromMap,
        ),
      ),
      statefulDisks: pulumi.decodeOptional(
        map['statefulDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerStatefulDisk.fromMap,
        ),
      ),
      statefulExternalIps: pulumi.decodeOptional(
        map['statefulExternalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerStatefulExternalIp.fromMap,
        ),
      ),
      statefulInternalIps: pulumi.decodeOptional(
        map['statefulInternalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerStatefulInternalIp.fromMap,
        ),
      ),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerStatus.fromMap,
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
          GetInstanceGroupManagerTargetSizePolicy.fromMap,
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
          GetInstanceGroupManagerUpdatePolicy.fromMap,
        ),
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerVersion.fromMap,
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
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
