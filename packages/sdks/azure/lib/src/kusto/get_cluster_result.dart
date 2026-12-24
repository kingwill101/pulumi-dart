// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_identity.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// The Kusto Cluster URI to be used for data ingestion.
  final String? dataIngestionUri,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetClusterIdentity>? identities,
  final String? location,
  final String? name,
  final String? resourceGroupName,
  final Map<String, String>? tags,

  /// The FQDN of the Azure Kusto Cluster.
  final String? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataIngestionUri': ?dataIngestionUri,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataIngestionUri: pulumi.decodeOptional(
        map['dataIngestionUri'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetClusterIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
    );
  }
}
