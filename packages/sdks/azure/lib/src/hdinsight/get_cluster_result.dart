// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_gateway.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// The HDInsight Cluster ID.
  final String? clusterId,

  /// The version of HDInsights which is used on this HDInsight Cluster.
  final String? clusterVersion,

  /// A map of versions of software used on this HDInsights Cluster.
  final Map<String, String>? componentVersions,

  /// The SSH Endpoint of the Edge Node for this HDInsight Cluster, if an Edge Node exists.
  final String? edgeSshEndpoint,

  /// A `gateway` block as defined below.
  final List<GetClusterGateway>? gateways,

  /// The HTTPS Endpoint for this HDInsight Cluster.
  final String? httpsEndpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Kafka Rest Proxy Endpoint for this HDInsight Cluster.
  final String? kafkaRestProxyEndpoint,

  /// The kind of HDInsight Cluster this is, such as a Spark or Storm cluster.
  final String? kind,

  /// The Azure Region in which this HDInsight Cluster exists.
  final String? location,

  /// The HDInsight Cluster name.
  final String? name,
  final String? resourceGroupName,

  /// The SSH Endpoint for this HDInsight Cluster.
  final String? sshEndpoint,

  /// A map of tags assigned to the HDInsight Cluster.
  final Map<String, String>? tags,

  /// The SKU / Tier of this HDInsight Cluster.
  final String? tier,

  /// The minimal supported TLS version.
  final String? tlsMinVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'clusterVersion': ?clusterVersion,
      'componentVersions': ?componentVersions,
      'edgeSshEndpoint': ?edgeSshEndpoint,
      'gateways': ?switch (gateways) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterGateway, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'httpsEndpoint': ?httpsEndpoint,
      'id': ?id,
      'kafkaRestProxyEndpoint': ?kafkaRestProxyEndpoint,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'sshEndpoint': ?sshEndpoint,
      'tags': ?tags,
      'tier': ?tier,
      'tlsMinVersion': ?tlsMinVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      clusterVersion: pulumi.decodeOptional(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      componentVersions: pulumi.decodeOptional(
        map['componentVersions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      edgeSshEndpoint: pulumi.decodeOptional(
        map['edgeSshEndpoint'],
        pulumi.decodeString,
      ),
      gateways: pulumi.decodeOptional(
        map['gateways'],
        (value) => pulumi.decodeObjectList(value, GetClusterGateway.fromMap),
      ),
      httpsEndpoint: pulumi.decodeOptional(
        map['httpsEndpoint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kafkaRestProxyEndpoint: pulumi.decodeOptional(
        map['kafkaRestProxyEndpoint'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sshEndpoint: pulumi.decodeOptional(
        map['sshEndpoint'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      tlsMinVersion: pulumi.decodeOptional(
        map['tlsMinVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
