// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_access_rules_option.dart';
import 'get_instance_dynamic_tier_option.dart';
import 'get_instance_maintenance_policy.dart';
import 'get_instance_upcoming_maintenance_schedule.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  final List<GetInstanceAccessRulesOption>? accessRulesOptions,
  final String? availableVersion,
  final String? capacityGib,
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final List<GetInstanceDynamicTierOption>? dynamicTierOptions,
  final Map<String, String>? effectiveLabels,
  final String? effectiveVersion,
  final String? filesystem,
  final bool? gkeSupportEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,
  final String? kmsKey,
  final Map<String, String>? labels,
  final String? location,
  final List<GetInstanceMaintenancePolicy>? maintenancePolicies,
  final String? mountPoint,
  final String? name,
  final String? network,
  final String? perUnitStorageThroughput,
  final String? placementPolicy,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? state,
  final String? stateReason,
  final String? targetVersion,
  final String? uid,
  final List<GetInstanceUpcomingMaintenanceSchedule>?
  upcomingMaintenanceSchedules,
  final String? updateTime,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRulesOptions': ?switch (accessRulesOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceAccessRulesOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'availableVersion': ?availableVersion,
      'capacityGib': ?capacityGib,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'dynamicTierOptions': ?switch (dynamicTierOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceDynamicTierOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'effectiveLabels': ?effectiveLabels,
      'effectiveVersion': ?effectiveVersion,
      'filesystem': ?filesystem,
      'gkeSupportEnabled': ?gkeSupportEnabled,
      'id': ?id,
      'instanceId': ?instanceId,
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'location': ?location,
      'maintenancePolicies': ?switch (maintenancePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMaintenancePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'mountPoint': ?mountPoint,
      'name': ?name,
      'network': ?network,
      'perUnitStorageThroughput': ?perUnitStorageThroughput,
      'placementPolicy': ?placementPolicy,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'state': ?state,
      'stateReason': ?stateReason,
      'targetVersion': ?targetVersion,
      'uid': ?uid,
      'upcomingMaintenanceSchedules': ?switch (upcomingMaintenanceSchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceUpcomingMaintenanceSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRulesOptions: pulumi.decodeOptional(
        map['accessRulesOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAccessRulesOption.fromMap,
        ),
      ),
      availableVersion: pulumi.decodeOptional(
        map['availableVersion'],
        pulumi.decodeString,
      ),
      capacityGib: pulumi.decodeOptional(
        map['capacityGib'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dynamicTierOptions: pulumi.decodeOptional(
        map['dynamicTierOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceDynamicTierOption.fromMap,
        ),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveVersion: pulumi.decodeOptional(
        map['effectiveVersion'],
        pulumi.decodeString,
      ),
      filesystem: pulumi.decodeOptional(map['filesystem'], pulumi.decodeString),
      gkeSupportEnabled: pulumi.decodeOptional(
        map['gkeSupportEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      kmsKey: pulumi.decodeOptional(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenancePolicies: pulumi.decodeOptional(
        map['maintenancePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMaintenancePolicy.fromMap,
        ),
      ),
      mountPoint: pulumi.decodeOptional(map['mountPoint'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      perUnitStorageThroughput: pulumi.decodeOptional(
        map['perUnitStorageThroughput'],
        pulumi.decodeString,
      ),
      placementPolicy: pulumi.decodeOptional(
        map['placementPolicy'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        pulumi.decodeString,
      ),
      targetVersion: pulumi.decodeOptional(
        map['targetVersion'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      upcomingMaintenanceSchedules: pulumi.decodeOptional(
        map['upcomingMaintenanceSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceUpcomingMaintenanceSchedule.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
