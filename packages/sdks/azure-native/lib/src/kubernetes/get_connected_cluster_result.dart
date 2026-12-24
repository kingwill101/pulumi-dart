// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aad_profile_response.dart';
import 'arc_agent_profile_response.dart';
import 'connected_cluster_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnectedCluster.
class GetConnectedClusterResult {
  /// AAD profile for the connected cluster.
  final AadProfileResponse? aadProfile;

  /// Base64 encoded public certificate used by the agent to do the initial handshake to the backend services in Azure.
  final String? agentPublicKeyCertificate;

  /// Version of the agent running on the connected cluster resource
  final String? agentVersion;

  /// Arc agentry configuration for the provisioned cluster.
  final ArcAgentProfileResponse? arcAgentProfile;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Indicates whether Azure Hybrid Benefit is opted in
  final String? azureHybridBenefit;

  /// Represents the connectivity status of the connected cluster.
  final String? connectivityStatus;

  /// The Kubernetes distribution running on this connected cluster.
  final String? distribution;

  /// The Kubernetes distribution version on this connected cluster.
  final String? distributionVersion;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The identity of the connected cluster.
  final ConnectedClusterIdentityResponse? identity;

  /// The infrastructure on which the Kubernetes cluster represented by this connected cluster is running on.
  final String? infrastructure;

  /// The kind of connected cluster.
  final String? kind;

  /// The Kubernetes version of the connected cluster resource
  final String? kubernetesVersion;

  /// Time representing the last instance when heart beat was received from the cluster
  final String? lastConnectivityTime;

  /// The geo-location where the resource lives
  final String? location;

  /// Expiration time of the managed identity certificate
  final String? managedIdentityCertificateExpirationTime;

  /// More properties related to the Connected Cluster
  final Map<String, String>? miscellaneousProperties;

  /// The name of the resource
  final String? name;

  /// Connected cluster offering
  final String? offering;

  /// The resource id of the private link scope this connected cluster is assigned to, if any.
  final String? privateLinkScopeResourceId;

  /// Property which describes the state of private link on a connected cluster resource.
  final String? privateLinkState;

  /// Provisioning state of the connected cluster resource.
  final String? provisioningState;

  /// Metadata pertaining to creation and last modification of the resource
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Number of CPU cores present in the connected cluster resource
  final int? totalCoreCount;

  /// Number of nodes present in the connected cluster resource
  final int? totalNodeCount;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetConnectedClusterResult].
  /// [aadProfile] AAD profile for the connected cluster.
  /// [agentPublicKeyCertificate] Base64 encoded public certificate used by the agent to do the initial handshake to the backend services in Azure.
  /// [agentVersion] Version of the agent running on the connected cluster resource
  /// [arcAgentProfile] Arc agentry configuration for the provisioned cluster.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [azureHybridBenefit] Indicates whether Azure Hybrid Benefit is opted in
  /// [connectivityStatus] Represents the connectivity status of the connected cluster.
  /// [distribution] The Kubernetes distribution running on this connected cluster.
  /// [distributionVersion] The Kubernetes distribution version on this connected cluster.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] The identity of the connected cluster.
  /// [infrastructure] The infrastructure on which the Kubernetes cluster represented by this connected cluster is running on.
  /// [kind] The kind of connected cluster.
  /// [kubernetesVersion] The Kubernetes version of the connected cluster resource
  /// [lastConnectivityTime] Time representing the last instance when heart beat was received from the cluster
  /// [location] The geo-location where the resource lives
  /// [managedIdentityCertificateExpirationTime] Expiration time of the managed identity certificate
  /// [miscellaneousProperties] More properties related to the Connected Cluster
  /// [name] The name of the resource
  /// [offering] Connected cluster offering
  /// [privateLinkScopeResourceId] The resource id of the private link scope this connected cluster is assigned to, if any.
  /// [privateLinkState] Property which describes the state of private link on a connected cluster resource.
  /// [provisioningState] Provisioning state of the connected cluster resource.
  /// [systemData] Metadata pertaining to creation and last modification of the resource
  /// [tags] Resource tags.
  /// [totalCoreCount] Number of CPU cores present in the connected cluster resource
  /// [totalNodeCount] Number of nodes present in the connected cluster resource
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.aadProfile,
    this.agentPublicKeyCertificate,
    this.agentVersion,
    this.arcAgentProfile,
    this.azureApiVersion,
    String? azureHybridBenefit,
    this.connectivityStatus,
    this.distribution,
    this.distributionVersion,
    this.id,
    this.identity,
    this.infrastructure,
    this.kind,
    this.kubernetesVersion,
    this.lastConnectivityTime,
    this.location,
    this.managedIdentityCertificateExpirationTime,
    this.miscellaneousProperties,
    this.name,
    this.offering,
    this.privateLinkScopeResourceId,
    String? privateLinkState,
    this.provisioningState,
    this.systemData,
    this.tags,
    this.totalCoreCount,
    this.totalNodeCount,
    this.type,
  }) : azureHybridBenefit = azureHybridBenefit ?? 'NotApplicable',
       privateLinkState = privateLinkState ?? 'Disabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadProfile': ?aadProfile?.toMap(),
      'agentPublicKeyCertificate': ?agentPublicKeyCertificate,
      'agentVersion': ?agentVersion,
      'arcAgentProfile': ?arcAgentProfile?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'azureHybridBenefit': ?azureHybridBenefit,
      'connectivityStatus': ?connectivityStatus,
      'distribution': ?distribution,
      'distributionVersion': ?distributionVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'infrastructure': ?infrastructure,
      'kind': ?kind,
      'kubernetesVersion': ?kubernetesVersion,
      'lastConnectivityTime': ?lastConnectivityTime,
      'location': ?location,
      'managedIdentityCertificateExpirationTime':
          ?managedIdentityCertificateExpirationTime,
      'miscellaneousProperties': ?miscellaneousProperties,
      'name': ?name,
      'offering': ?offering,
      'privateLinkScopeResourceId': ?privateLinkScopeResourceId,
      'privateLinkState': ?privateLinkState,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'totalCoreCount': ?totalCoreCount,
      'totalNodeCount': ?totalNodeCount,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadProfile: pulumi.decodeNullableObject(
        map['aadProfile'],
        AadProfileResponse.fromMap,
      ),
      agentPublicKeyCertificate: pulumi.decodeOptional(
        map['agentPublicKeyCertificate'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptional(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      arcAgentProfile: pulumi.decodeNullableObject(
        map['arcAgentProfile'],
        ArcAgentProfileResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureHybridBenefit: pulumi.decodeOptional(
        map['azureHybridBenefit'],
        pulumi.decodeString,
      ),
      connectivityStatus: pulumi.decodeOptional(
        map['connectivityStatus'],
        pulumi.decodeString,
      ),
      distribution: pulumi.decodeOptional(
        map['distribution'],
        pulumi.decodeString,
      ),
      distributionVersion: pulumi.decodeOptional(
        map['distributionVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ConnectedClusterIdentityResponse.fromMap,
      ),
      infrastructure: pulumi.decodeOptional(
        map['infrastructure'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      kubernetesVersion: pulumi.decodeOptional(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      lastConnectivityTime: pulumi.decodeOptional(
        map['lastConnectivityTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedIdentityCertificateExpirationTime: pulumi.decodeOptional(
        map['managedIdentityCertificateExpirationTime'],
        pulumi.decodeString,
      ),
      miscellaneousProperties: pulumi.decodeOptional(
        map['miscellaneousProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offering: pulumi.decodeOptional(map['offering'], pulumi.decodeString),
      privateLinkScopeResourceId: pulumi.decodeOptional(
        map['privateLinkScopeResourceId'],
        pulumi.decodeString,
      ),
      privateLinkState: pulumi.decodeOptional(
        map['privateLinkState'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalCoreCount: pulumi.decodeOptional(
        map['totalCoreCount'],
        pulumi.decodeInt,
      ),
      totalNodeCount: pulumi.decodeOptional(
        map['totalNodeCount'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
