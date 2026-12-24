// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_maintenance_policy.dart';
import 'get_instance_maintenance_schedule.dart';
import 'get_instance_memcache_node.dart';
import 'get_instance_memcache_parameter.dart';
import 'get_instance_node_config.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  final String? authorizedNetwork,
  final String? createTime,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? discoveryEndpoint,
  final String? displayName,
  final Map<String, String>? effectiveLabels,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final List<GetInstanceMaintenancePolicy>? maintenancePolicies,
  final List<GetInstanceMaintenanceSchedule>? maintenanceSchedules,
  final String? memcacheFullVersion,
  final List<GetInstanceMemcacheNode>? memcacheNodes,
  final List<GetInstanceMemcacheParameter>? memcacheParameters,
  final String? memcacheVersion,
  final String? name,
  final List<GetInstanceNodeConfig>? nodeConfigs,
  final int? nodeCount,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? region,
  final List<String>? reservedIpRangeIds,
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedNetwork': ?authorizedNetwork,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'discoveryEndpoint': ?discoveryEndpoint,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'id': ?id,
      'labels': ?labels,
      'maintenancePolicies': ?switch (maintenancePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMaintenancePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maintenanceSchedules': ?switch (maintenanceSchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMaintenanceSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'memcacheFullVersion': ?memcacheFullVersion,
      'memcacheNodes': ?switch (memcacheNodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMemcacheNode,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'memcacheParameters': ?switch (memcacheParameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMemcacheParameter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'memcacheVersion': ?memcacheVersion,
      'name': ?name,
      'nodeConfigs': ?switch (nodeConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceNodeConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'nodeCount': ?nodeCount,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'reservedIpRangeIds': ?reservedIpRangeIds,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedNetwork: pulumi.decodeOptional(
        map['authorizedNetwork'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      discoveryEndpoint: pulumi.decodeOptional(
        map['discoveryEndpoint'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maintenancePolicies: pulumi.decodeOptional(
        map['maintenancePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMaintenancePolicy.fromMap,
        ),
      ),
      maintenanceSchedules: pulumi.decodeOptional(
        map['maintenanceSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMaintenanceSchedule.fromMap,
        ),
      ),
      memcacheFullVersion: pulumi.decodeOptional(
        map['memcacheFullVersion'],
        pulumi.decodeString,
      ),
      memcacheNodes: pulumi.decodeOptional(
        map['memcacheNodes'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceMemcacheNode.fromMap),
      ),
      memcacheParameters: pulumi.decodeOptional(
        map['memcacheParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMemcacheParameter.fromMap,
        ),
      ),
      memcacheVersion: pulumi.decodeOptional(
        map['memcacheVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeConfigs: pulumi.decodeOptional(
        map['nodeConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceNodeConfig.fromMap),
      ),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      reservedIpRangeIds: pulumi.decodeOptional(
        map['reservedIpRangeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
