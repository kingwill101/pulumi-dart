// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovery_endpoint_response_redis_v1beta1.dart';
import 'psc_config_response_redis_v1beta1.dart';
import 'psc_connection_response_redis_v1beta1.dart';
import 'state_info_response_redis_v1beta1.dart';

/// Result data returned by getCluster.
class const GetClusterRedisV1beta1Result({
  /// Optional. The authorization mode of the Redis cluster. If not provided, auth feature is disabled for the cluster.
  final String? authorizationMode,

  /// The timestamp associated with the cluster creation request.
  final String? createTime,

  /// Endpoints created on each given network, for Redis clients to connect to the cluster. Currently only one discovery endpoint is supported.
  final List<DiscoveryEndpointResponseRedisV1beta1>? discoveryEndpoints,

  /// Unique name of the resource in this scope including project and location using the form: `projects/{project_id}/locations/{location_id}/clusters/{cluster_id}`
  final String? name,

  /// Each PscConfig configures the consumer network where IPs will be designated to the cluster for client access through Private Service Connect Automation. Currently, only one PscConfig is supported.
  final List<PscConfigResponseRedisV1beta1>? pscConfigs,

  /// PSC connections for discovery of the cluster topology and accessing the cluster.
  final List<PscConnectionResponseRedisV1beta1>? pscConnections,

  /// Optional. The number of replica nodes per shard.
  final int? replicaCount,

  /// Number of shards for the Redis cluster.
  final int? shardCount,

  /// Redis memory size in GB for the entire cluster.
  final int? sizeGb,

  /// The current state of this cluster. Can be CREATING, READY, UPDATING, DELETING and SUSPENDED
  final String? state,

  /// Additional information about the current state of the cluster.
  final StateInfoResponseRedisV1beta1? stateInfo,

  /// Optional. The in-transit encryption for the Redis cluster. If not provided, encryption is disabled for the cluster.
  final String? transitEncryptionMode,

  /// System assigned, unique identifier for the cluster.
  final String? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationMode': ?authorizationMode,
      'createTime': ?createTime,
      'discoveryEndpoints': ?switch (discoveryEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DiscoveryEndpointResponseRedisV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'pscConfigs': ?switch (pscConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PscConfigResponseRedisV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pscConnections': ?switch (pscConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PscConnectionResponseRedisV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'replicaCount': ?replicaCount,
      'shardCount': ?shardCount,
      'sizeGb': ?sizeGb,
      'state': ?state,
      'stateInfo': ?stateInfo?.toMap(),
      'transitEncryptionMode': ?transitEncryptionMode,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationMode: pulumi.decodeOptional(
        map['authorizationMode'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      discoveryEndpoints: pulumi.decodeOptional(
        map['discoveryEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          DiscoveryEndpointResponseRedisV1beta1.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pscConfigs: pulumi.decodeOptional(
        map['pscConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PscConfigResponseRedisV1beta1.fromMap,
        ),
      ),
      pscConnections: pulumi.decodeOptional(
        map['pscConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PscConnectionResponseRedisV1beta1.fromMap,
        ),
      ),
      replicaCount: pulumi.decodeOptional(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      shardCount: pulumi.decodeOptional(map['shardCount'], pulumi.decodeInt),
      sizeGb: pulumi.decodeOptional(map['sizeGb'], pulumi.decodeInt),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateInfo: pulumi.decodeNullableObject(
        map['stateInfo'],
        StateInfoResponseRedisV1beta1.fromMap,
      ),
      transitEncryptionMode: pulumi.decodeOptional(
        map['transitEncryptionMode'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
