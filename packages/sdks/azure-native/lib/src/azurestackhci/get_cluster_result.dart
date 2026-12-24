// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_desired_properties_response.dart';
import 'cluster_reported_properties_response.dart';
import 'isolated_vm_attestation_configuration_response.dart';
import 'log_collection_properties_response.dart';
import 'remote_support_properties_response.dart';
import 'software_assurance_properties_response.dart';
import 'system_data_response.dart';
import 'user_assigned_identity_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// Object id of cluster AAD identity.
  final String? aadApplicationObjectId,

  /// App id of cluster AAD identity.
  final String? aadClientId,

  /// Id of cluster identity service principal.
  final String? aadServicePrincipalObjectId,

  /// Tenant id of cluster AAD identity.
  final String? aadTenantId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Type of billing applied to the resource.
  final String? billingModel,

  /// Unique, immutable resource id.
  final String? cloudId,

  /// Endpoint configured for management from the Azure portal.
  final String? cloudManagementEndpoint,

  /// Overall connectivity status for the cluster resource.
  final String? connectivityStatus,

  /// Desired properties of the cluster.
  final ClusterDesiredPropertiesResponse? desiredProperties,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Attestation configurations for isolated VM (e.g. TVM, CVM) of the cluster.
  final IsolatedVmAttestationConfigurationResponse?
  isolatedVmAttestationConfiguration,

  /// Most recent billing meter timestamp.
  final String? lastBillingTimestamp,

  /// Most recent cluster sync timestamp.
  final String? lastSyncTimestamp,

  /// The geo-location where the resource lives
  final String? location,

  /// Log Collection properties of the cluster.
  final LogCollectionPropertiesResponse? logCollectionProperties,

  /// The name of the resource
  final String? name,

  /// The service principal ID of the system assigned identity. This property will only be provided for a system assigned identity.
  final String? principalId,

  /// Provisioning state.
  final String? provisioningState,

  /// First cluster sync timestamp.
  final String? registrationTimestamp,

  /// RemoteSupport properties of the cluster.
  final RemoteSupportPropertiesResponse? remoteSupportProperties,

  /// Properties reported by cluster agent.
  final ClusterReportedPropertiesResponse? reportedProperties,

  /// Object id of RP Service Principal
  final String? resourceProviderObjectId,

  /// Region specific DataPath Endpoint of the cluster.
  final String? serviceEndpoint,

  /// Software Assurance properties of the cluster.
  final SoftwareAssurancePropertiesResponse? softwareAssuranceProperties,

  /// Status of the cluster agent.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The tenant ID of the system assigned identity. This property will only be provided for a system assigned identity.
  final String? tenantId,

  /// Number of days remaining in the trial period.
  final double? trialDaysRemaining,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The set of user assigned identities associated with the resource. The userAssignedIdentities dictionary keys will be ARM resource ids in the form: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/{identityName}. The dictionary values can be empty objects ({}) in requests.
  final Map<String, UserAssignedIdentityResponse>? userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadApplicationObjectId': ?aadApplicationObjectId,
      'aadClientId': ?aadClientId,
      'aadServicePrincipalObjectId': ?aadServicePrincipalObjectId,
      'aadTenantId': ?aadTenantId,
      'azureApiVersion': ?azureApiVersion,
      'billingModel': ?billingModel,
      'cloudId': ?cloudId,
      'cloudManagementEndpoint': ?cloudManagementEndpoint,
      'connectivityStatus': ?connectivityStatus,
      'desiredProperties': ?desiredProperties?.toMap(),
      'id': ?id,
      'isolatedVmAttestationConfiguration': ?isolatedVmAttestationConfiguration
          ?.toMap(),
      'lastBillingTimestamp': ?lastBillingTimestamp,
      'lastSyncTimestamp': ?lastSyncTimestamp,
      'location': ?location,
      'logCollectionProperties': ?logCollectionProperties?.toMap(),
      'name': ?name,
      'principalId': ?principalId,
      'provisioningState': ?provisioningState,
      'registrationTimestamp': ?registrationTimestamp,
      'remoteSupportProperties': ?remoteSupportProperties?.toMap(),
      'reportedProperties': ?reportedProperties?.toMap(),
      'resourceProviderObjectId': ?resourceProviderObjectId,
      'serviceEndpoint': ?serviceEndpoint,
      'softwareAssuranceProperties': ?softwareAssuranceProperties?.toMap(),
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tenantId': ?tenantId,
      'trialDaysRemaining': ?trialDaysRemaining,
      'type': ?type,
      'userAssignedIdentities': ?switch (userAssignedIdentities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            UserAssignedIdentityResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadApplicationObjectId: pulumi.decodeOptional(
        map['aadApplicationObjectId'],
        pulumi.decodeString,
      ),
      aadClientId: pulumi.decodeOptional(
        map['aadClientId'],
        pulumi.decodeString,
      ),
      aadServicePrincipalObjectId: pulumi.decodeOptional(
        map['aadServicePrincipalObjectId'],
        pulumi.decodeString,
      ),
      aadTenantId: pulumi.decodeOptional(
        map['aadTenantId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      billingModel: pulumi.decodeOptional(
        map['billingModel'],
        pulumi.decodeString,
      ),
      cloudId: pulumi.decodeOptional(map['cloudId'], pulumi.decodeString),
      cloudManagementEndpoint: pulumi.decodeOptional(
        map['cloudManagementEndpoint'],
        pulumi.decodeString,
      ),
      connectivityStatus: pulumi.decodeOptional(
        map['connectivityStatus'],
        pulumi.decodeString,
      ),
      desiredProperties: pulumi.decodeNullableObject(
        map['desiredProperties'],
        ClusterDesiredPropertiesResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isolatedVmAttestationConfiguration: pulumi.decodeNullableObject(
        map['isolatedVmAttestationConfiguration'],
        IsolatedVmAttestationConfigurationResponse.fromMap,
      ),
      lastBillingTimestamp: pulumi.decodeOptional(
        map['lastBillingTimestamp'],
        pulumi.decodeString,
      ),
      lastSyncTimestamp: pulumi.decodeOptional(
        map['lastSyncTimestamp'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logCollectionProperties: pulumi.decodeNullableObject(
        map['logCollectionProperties'],
        LogCollectionPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      registrationTimestamp: pulumi.decodeOptional(
        map['registrationTimestamp'],
        pulumi.decodeString,
      ),
      remoteSupportProperties: pulumi.decodeNullableObject(
        map['remoteSupportProperties'],
        RemoteSupportPropertiesResponse.fromMap,
      ),
      reportedProperties: pulumi.decodeNullableObject(
        map['reportedProperties'],
        ClusterReportedPropertiesResponse.fromMap,
      ),
      resourceProviderObjectId: pulumi.decodeOptional(
        map['resourceProviderObjectId'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeOptional(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      softwareAssuranceProperties: pulumi.decodeNullableObject(
        map['softwareAssuranceProperties'],
        SoftwareAssurancePropertiesResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      trialDaysRemaining: pulumi.decodeOptional(
        map['trialDaysRemaining'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptional(
        map['userAssignedIdentities'],
        (value) =>
            pulumi.decodeObjectMap(value, UserAssignedIdentityResponse.fromMap),
      ),
    );
  }
}
