// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_memcache_v1beta2_maintenance_policy_response.dart';
import 'instance_message_response_memcache_v1beta2.dart';
import 'maintenance_schedule_response_memcache_v1beta2.dart';
import 'memcache_parameters_response_memcache_v1beta2.dart';
import 'node_config_response_memcache_v1beta2.dart';
import 'node_response_memcache_v1beta2.dart';

/// Result data returned by getInstance.
class const GetInstanceMemcacheV1beta2Result({
  /// The full name of the Google Compute Engine [network](https://cloud.google.com/vpc/docs/vpc) to which the instance is connected. If left unspecified, the `default` network will be used.
  final String? authorizedNetwork,

  /// The time the instance was created.
  final String? createTime,

  /// Endpoint for the Discovery API.
  final String? discoveryEndpoint,

  /// User provided name for the instance, which is only used for display purposes. Cannot be more than 80 characters.
  final String? displayName,

  /// List of messages that describe the current state of the Memcached instance.
  final List<InstanceMessageResponseMemcacheV1beta2>? instanceMessages,

  /// Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final Map<String, String>? labels,

  /// The maintenance policy for the instance. If not provided, the maintenance event will be performed based on Memorystore internal rollout schedule.
  final GoogleCloudMemcacheV1beta2MaintenancePolicyResponse? maintenancePolicy,

  /// Published maintenance schedule.
  final MaintenanceScheduleResponseMemcacheV1beta2? maintenanceSchedule,

  /// The full version of memcached server running on this instance. System automatically determines the full memcached version for an instance based on the input MemcacheVersion. The full version format will be "memcached-1.5.16".
  final String? memcacheFullVersion,

  /// List of Memcached nodes. Refer to Node message for more details.
  final List<NodeResponseMemcacheV1beta2>? memcacheNodes,

  /// The major version of Memcached software. If not provided, latest supported version will be used. Currently the latest supported major version is `MEMCACHE_1_5`. The minor version will be automatically determined by our system based on the latest supported minor version.
  final String? memcacheVersion,

  /// Unique name of the resource in this scope including project and location using the form: `projects/{project_id}/locations/{location_id}/instances/{instance_id}` Note: Memcached instances are managed and addressed at the regional level so `location_id` here refers to a Google Cloud region; however, users may choose which zones Memcached nodes should be provisioned in within an instance. Refer to zones field for more details.
  final String? name,

  /// Configuration for Memcached nodes.
  final NodeConfigResponseMemcacheV1beta2? nodeConfig,

  /// Number of nodes in the Memcached instance.
  final int? nodeCount,

  /// User defined parameters to apply to the memcached process on each node.
  final MemcacheParametersResponseMemcacheV1beta2? parameters,

  /// Optional. Contains the id of allocated IP address ranges associated with the private service access connection for example, "test-default" associated with IP range 10.0.0.0/29.
  final List<String>? reservedIpRangeId,

  /// The state of this Memcached instance.
  final String? state,

  /// Returns true if there is an update waiting to be applied
  final bool? updateAvailable,

  /// The time the instance was updated.
  final String? updateTime,

  /// Zones in which Memcached nodes should be provisioned. Memcached nodes will be equally distributed across these zones. If not provided, the service will by default create nodes in all zones in the region for the instance.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedNetwork': ?authorizedNetwork,
      'createTime': ?createTime,
      'discoveryEndpoint': ?discoveryEndpoint,
      'displayName': ?displayName,
      'instanceMessages': ?switch (instanceMessages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InstanceMessageResponseMemcacheV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'labels': ?labels,
      'maintenancePolicy': ?maintenancePolicy?.toMap(),
      'maintenanceSchedule': ?maintenanceSchedule?.toMap(),
      'memcacheFullVersion': ?memcacheFullVersion,
      'memcacheNodes': ?switch (memcacheNodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NodeResponseMemcacheV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'memcacheVersion': ?memcacheVersion,
      'name': ?name,
      'nodeConfig': ?nodeConfig?.toMap(),
      'nodeCount': ?nodeCount,
      'parameters': ?parameters?.toMap(),
      'reservedIpRangeId': ?reservedIpRangeId,
      'state': ?state,
      'updateAvailable': ?updateAvailable,
      'updateTime': ?updateTime,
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
      discoveryEndpoint: pulumi.decodeOptional(
        map['discoveryEndpoint'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      instanceMessages: pulumi.decodeOptional(
        map['instanceMessages'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceMessageResponseMemcacheV1beta2.fromMap,
        ),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maintenancePolicy: pulumi.decodeNullableObject(
        map['maintenancePolicy'],
        GoogleCloudMemcacheV1beta2MaintenancePolicyResponse.fromMap,
      ),
      maintenanceSchedule: pulumi.decodeNullableObject(
        map['maintenanceSchedule'],
        MaintenanceScheduleResponseMemcacheV1beta2.fromMap,
      ),
      memcacheFullVersion: pulumi.decodeOptional(
        map['memcacheFullVersion'],
        pulumi.decodeString,
      ),
      memcacheNodes: pulumi.decodeOptional(
        map['memcacheNodes'],
        (value) =>
            pulumi.decodeObjectList(value, NodeResponseMemcacheV1beta2.fromMap),
      ),
      memcacheVersion: pulumi.decodeOptional(
        map['memcacheVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeConfig: pulumi.decodeNullableObject(
        map['nodeConfig'],
        NodeConfigResponseMemcacheV1beta2.fromMap,
      ),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      parameters: pulumi.decodeNullableObject(
        map['parameters'],
        MemcacheParametersResponseMemcacheV1beta2.fromMap,
      ),
      reservedIpRangeId: pulumi.decodeOptional(
        map['reservedIpRangeId'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateAvailable: pulumi.decodeOptional(
        map['updateAvailable'],
        pulumi.decodeBool,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
