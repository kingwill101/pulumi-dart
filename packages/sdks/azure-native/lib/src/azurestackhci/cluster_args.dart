// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_desired_properties.dart';
import 'software_assurance_properties.dart';

/// {@template pulumi_azurestackhci_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_cluster_args_doc}
class const ClusterArgs({
  /// Object id of cluster AAD identity.
  final pulumi.Input<String?>? aadApplicationObjectId,

  /// App id of cluster AAD identity.
  final pulumi.Input<String?>? aadClientId,

  /// Id of cluster identity service principal.
  final pulumi.Input<String?>? aadServicePrincipalObjectId,

  /// Tenant id of cluster AAD identity.
  final pulumi.Input<String?>? aadTenantId,

  /// Endpoint configured for management from the Azure portal.
  final pulumi.Input<String?>? cloudManagementEndpoint,

  /// The name of the cluster.
  final pulumi.Input<String?>? clusterName,

  /// Desired properties of the cluster.
  final pulumi.Input<ClusterDesiredProperties?>? desiredProperties,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Software Assurance properties of the cluster.
  final pulumi.Input<SoftwareAssuranceProperties?>? softwareAssuranceProperties,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of managed service identity (where both SystemAssigned and UserAssigned types are allowed).
  required final pulumi.Input<dynamic> type,

  /// The set of user assigned identities associated with the resource. The userAssignedIdentities dictionary keys will be ARM resource ids in the form: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/{identityName}. The dictionary values can be empty objects ({}) in requests.
  final pulumi.Input<List<String>?>? userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadApplicationObjectId': ?aadApplicationObjectId,
      'aadClientId': ?aadClientId,
      'aadServicePrincipalObjectId': ?aadServicePrincipalObjectId,
      'aadTenantId': ?aadTenantId,
      'cloudManagementEndpoint': ?cloudManagementEndpoint,
      'clusterName': ?clusterName,
      'desiredProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterDesiredProperties,
            Map<String, dynamic>
          >(desiredProperties, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'softwareAssuranceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareAssuranceProperties,
            Map<String, dynamic>
          >(softwareAssuranceProperties, (value) => value.toMap()),
      'tags': ?tags,
      'type': type,
      'userAssignedIdentities': ?userAssignedIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadApplicationObjectId: pulumi.decodeOptionalInput(
        map['aadApplicationObjectId'],
        pulumi.decodeString,
      ),
      aadClientId: pulumi.decodeOptionalInput(
        map['aadClientId'],
        pulumi.decodeString,
      ),
      aadServicePrincipalObjectId: pulumi.decodeOptionalInput(
        map['aadServicePrincipalObjectId'],
        pulumi.decodeString,
      ),
      aadTenantId: pulumi.decodeOptionalInput(
        map['aadTenantId'],
        pulumi.decodeString,
      ),
      cloudManagementEndpoint: pulumi.decodeOptionalInput(
        map['cloudManagementEndpoint'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      desiredProperties: pulumi.decodeOptionalObjectInput(
        map['desiredProperties'],
        ClusterDesiredProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      softwareAssuranceProperties: pulumi.decodeOptionalObjectInput(
        map['softwareAssuranceProperties'],
        SoftwareAssuranceProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
