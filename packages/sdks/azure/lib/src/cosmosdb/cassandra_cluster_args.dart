// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_cluster_identity.dart';

/// {@template pulumi_cosmosdb_cassandra_cluster_cassandra_cluster_args_doc}
/// The set of arguments for CassandraCluster.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_cassandra_cluster_cassandra_cluster_args_doc}
class const CassandraClusterArgs({
  /// The authentication method that is used to authenticate clients. Possible values are `None` and `Cassandra`. Defaults to `Cassandra`.
  final pulumi.Input<String?>? authenticationMethod,

  /// A list of TLS certificates that is used to authorize client connecting to the Cassandra Cluster.
  final pulumi.Input<List<String>?>? clientCertificatePems,

  /// The initial admin password for this Cassandra Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> defaultAdminPassword,

  /// The ID of the delegated management subnet for this Cassandra Cluster. Changing this forces a new Cassandra Cluster to be created.
  required final pulumi.Input<String> delegatedManagementSubnetId,

  /// A list of TLS certificates that is used to authorize gossip from unmanaged Cassandra Data Center.
  final pulumi.Input<List<String>?>? externalGossipCertificatePems,

  /// A list of IP Addresses of the seed nodes in unmanaged the Cassandra Data Center which will be added to the seed node lists of all managed nodes.
  final pulumi.Input<List<String>?>? externalSeedNodeIpAddresses,

  /// The number of hours to wait between taking a backup of the Cassandra Cluster. Defaults to `24`.
  ///
  /// &gt; **Note:** To disable this feature, set this property to `0`.
  final pulumi.Input<int?>? hoursBetweenBackups,

  /// An `identity` block as defined below.
  final pulumi.Input<CassandraClusterIdentity?>? identity,

  /// The Azure Region where the Cassandra Cluster should exist. Changing this forces a new Cassandra Cluster to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Cassandra Cluster. Changing this forces a new Cassandra Cluster to be created.
  final pulumi.Input<String?>? name,

  /// Is the automatic repair enabled on the Cassandra Cluster? Defaults to `true`.
  final pulumi.Input<bool?>? repairEnabled,

  /// The name of the Resource Group where the Cassandra Cluster should exist. Changing this forces a new Cassandra Cluster to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The version of Cassandra what the Cluster converges to run. Possible values are `3.11`, `4.0`, `4.1` and `5.0`. Defaults to `3.11`. Changing this forces a new Cassandra Cluster to be created.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMethod': ?authenticationMethod,
      'clientCertificatePems': ?clientCertificatePems,
      'defaultAdminPassword': defaultAdminPassword,
      'delegatedManagementSubnetId': delegatedManagementSubnetId,
      'externalGossipCertificatePems': ?externalGossipCertificatePems,
      'externalSeedNodeIpAddresses': ?externalSeedNodeIpAddresses,
      'hoursBetweenBackups': ?hoursBetweenBackups,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            CassandraClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'repairEnabled': ?repairEnabled,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMethod: pulumi.decodeOptionalInput(
        map['authenticationMethod'],
        pulumi.decodeString,
      ),
      clientCertificatePems: pulumi.decodeOptionalInput(
        map['clientCertificatePems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultAdminPassword: pulumi.decodeInput(
        map['defaultAdminPassword'],
        pulumi.decodeString,
      ),
      delegatedManagementSubnetId: pulumi.decodeInput(
        map['delegatedManagementSubnetId'],
        pulumi.decodeString,
      ),
      externalGossipCertificatePems: pulumi.decodeOptionalInput(
        map['externalGossipCertificatePems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      externalSeedNodeIpAddresses: pulumi.decodeOptionalInput(
        map['externalSeedNodeIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hoursBetweenBackups: pulumi.decodeOptionalInput(
        map['hoursBetweenBackups'],
        pulumi.decodeInt,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        CassandraClusterIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      repairEnabled: pulumi.decodeOptionalInput(
        map['repairEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
