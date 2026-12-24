// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_connection_config_response_alloydb_v1alpha.dart';
import 'machine_config_response_alloydb_v1alpha.dart';
import 'node_response_alloydb_v1alpha.dart';
import 'query_insights_instance_config_response_alloydb_v1alpha.dart';
import 'read_pool_config_response_alloydb_v1alpha.dart';
import 'update_policy_response.dart';

/// Result data returned by getInstance.
class const GetInstanceAlloydbV1alphaResult({
  /// Annotations to allow client tools to store small amount of arbitrary data. This is distinct from labels. https://google.aip.dev/128
  final Map<String, String>? annotations,

  /// Availability type of an Instance. If empty, defaults to REGIONAL for primary instances. For read pools, availability_type is always UNSPECIFIED. Instances in the read pools are evenly distributed across available zones within the region (i.e. read pools with more than one node will have a node in at least two zones).
  final String? availabilityType,

  /// Optional. Client connection specific configurations
  final ClientConnectionConfigResponseAlloydbV1alpha? clientConnectionConfig,

  /// Create time stamp
  final String? createTime,

  /// Database flags. Set at instance level. * They are copied from primary instance on read instance creation. * Read instances can set new or override existing flags that are relevant for reads, e.g. for enabling columnar cache on a read instance. Flags set on read instance may or may not be present on primary. This is a list of "key": "value" pairs. "key": The name of the flag. These flags are passed at instance setup time, so include both server options and system variables for Postgres. Flags are specified with underscores, not hyphens. "value": The value of the flag. Booleans are set to **on** for true and **off** for false. This field must be omitted if the flag doesn't take a value.
  final Map<String, String>? databaseFlags,

  /// Delete time stamp
  final String? deleteTime,

  /// User-settable and human-readable display name for the Instance.
  final String? displayName,

  /// For Resource freshness validation (https://google.aip.dev/154)
  final String? etag,

  /// The Compute Engine zone that the instance should serve from, per https://cloud.google.com/compute/docs/regions-zones This can ONLY be specified for ZONAL instances. If present for a REGIONAL instance, an error will be thrown. If this is absent for a ZONAL instance, instance is created in a random zone with available capacity.
  final String? gceZone,

  /// The type of the instance. Specified at creation time.
  final String? instanceType,

  /// The IP address for the Instance. This is the connection endpoint for an end-user application.
  final String? ipAddress,

  /// Labels as key value pairs
  final Map<String, String>? labels,

  /// Configurations for the machines that host the underlying database engine.
  final MachineConfigResponseAlloydbV1alpha? machineConfig,

  /// The name of the instance resource with the format: * projects/{project}/locations/{region}/clusters/{cluster_id}/instances/{instance_id} where the cluster and instance ID segments should satisfy the regex expression `[a-z]([a-z0-9-]{0,61}[a-z0-9])?`, e.g. 1-63 characters of lowercase letters, numbers, and dashes, starting with a letter, and ending with a letter or number. For more details see https://google.aip.dev/122. The prefix of the instance resource name is the name of the parent resource: * projects/{project}/locations/{region}/clusters/{cluster_id}
  final String? name,

  /// List of available read-only VMs in this instance, including the standby for a PRIMARY instance.
  final List<NodeResponseAlloydbV1alpha>? nodes,

  /// Configuration for query insights.
  final QueryInsightsInstanceConfigResponseAlloydbV1alpha? queryInsightsConfig,

  /// Read pool instance configuration. This is required if the value of instanceType is READ_POOL.
  final ReadPoolConfigResponseAlloydbV1alpha? readPoolConfig,

  /// Reconciling (https://google.aip.dev/128#reconciliation). Set to true if the current state of Instance does not match the user's intended state, and the service is actively updating the resource to reconcile them. This can happen due to user-triggered updates or system actions like failover or maintenance.
  final bool? reconciling,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// The current serving state of the instance.
  final String? state,

  /// The system-generated UID of the resource. The UID is assigned when the resource is created, and it is retained until it is deleted.
  final String? uid,

  /// Update policy that will be applied during instance update. This field is not persisted when you update the instance. To use a non-default update policy, you must specify explicitly specify the value in each update request.
  final UpdatePolicyResponse? updatePolicy,

  /// Update time stamp
  final String? updateTime,

  /// This is set for the read-write VM of the PRIMARY instance only.
  final NodeResponseAlloydbV1alpha? writableNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'availabilityType': ?availabilityType,
      'clientConnectionConfig': ?clientConnectionConfig?.toMap(),
      'createTime': ?createTime,
      'databaseFlags': ?databaseFlags,
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'etag': ?etag,
      'gceZone': ?gceZone,
      'instanceType': ?instanceType,
      'ipAddress': ?ipAddress,
      'labels': ?labels,
      'machineConfig': ?machineConfig?.toMap(),
      'name': ?name,
      'nodes': ?switch (nodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NodeResponseAlloydbV1alpha,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'queryInsightsConfig': ?queryInsightsConfig?.toMap(),
      'readPoolConfig': ?readPoolConfig?.toMap(),
      'reconciling': ?reconciling,
      'satisfiesPzs': ?satisfiesPzs,
      'state': ?state,
      'uid': ?uid,
      'updatePolicy': ?updatePolicy?.toMap(),
      'updateTime': ?updateTime,
      'writableNode': ?writableNode?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      availabilityType: pulumi.decodeOptional(
        map['availabilityType'],
        pulumi.decodeString,
      ),
      clientConnectionConfig: pulumi.decodeNullableObject(
        map['clientConnectionConfig'],
        ClientConnectionConfigResponseAlloydbV1alpha.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      databaseFlags: pulumi.decodeOptional(
        map['databaseFlags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      gceZone: pulumi.decodeOptional(map['gceZone'], pulumi.decodeString),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineConfig: pulumi.decodeNullableObject(
        map['machineConfig'],
        MachineConfigResponseAlloydbV1alpha.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodes: pulumi.decodeOptional(
        map['nodes'],
        (value) =>
            pulumi.decodeObjectList(value, NodeResponseAlloydbV1alpha.fromMap),
      ),
      queryInsightsConfig: pulumi.decodeNullableObject(
        map['queryInsightsConfig'],
        QueryInsightsInstanceConfigResponseAlloydbV1alpha.fromMap,
      ),
      readPoolConfig: pulumi.decodeNullableObject(
        map['readPoolConfig'],
        ReadPoolConfigResponseAlloydbV1alpha.fromMap,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updatePolicy: pulumi.decodeNullableObject(
        map['updatePolicy'],
        UpdatePolicyResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      writableNode: pulumi.decodeNullableObject(
        map['writableNode'],
        NodeResponseAlloydbV1alpha.fromMap,
      ),
    );
  }
}
