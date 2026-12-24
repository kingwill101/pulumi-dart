// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_hci_cluster_identity.dart';

/// Result data returned by getHciCluster.
class const GetHciClusterResult({
  /// The ID of the Automanage Configuration assigned to the Azure Stack HCI Cluster.
  final String? automanageConfigurationId,

  /// The Client ID of the Azure Active Directory used by the Azure Stack HCI Cluster.
  final String? clientId,

  /// An immutable UUID for the Azure Stack HCI Cluster.
  final String? cloudId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetHciClusterIdentity>? identities,

  /// The Azure Region where the Azure Stack HCI Cluster exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The object ID of the Resource Provider Service Principal.
  final String? resourceProviderObjectId,

  /// The region specific Data Path Endpoint of the Azure Stack HCI Cluster.
  final String? serviceEndpoint,

  /// A mapping of tags assigned to the Azure Stack HCI Cluster.
  final Map<String, String>? tags,

  /// The Tenant ID associated with this Managed Service Identity.
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automanageConfigurationId': ?automanageConfigurationId,
      'clientId': ?clientId,
      'cloudId': ?cloudId,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetHciClusterIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'resourceProviderObjectId': ?resourceProviderObjectId,
      'serviceEndpoint': ?serviceEndpoint,
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automanageConfigurationId: pulumi.decodeOptional(
        map['automanageConfigurationId'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      cloudId: pulumi.decodeOptional(map['cloudId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetHciClusterIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceProviderObjectId: pulumi.decodeOptional(
        map['resourceProviderObjectId'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeOptional(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
