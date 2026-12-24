// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_property_response.dart';
import 'feature_store_settings_response.dart';
import 'managed_network_settings_response.dart';
import 'managed_service_identity_response.dart';
import 'notebook_resource_info_response.dart';
import 'private_endpoint_connection_response.dart';
import 'serverless_compute_settings_response.dart';
import 'service_managed_resources_settings_response.dart';
import 'shared_private_link_resource_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';
import 'workspace_hub_config_response.dart';

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  /// The flag to indicate whether to allow public access when behind VNet.
  final bool? allowPublicAccessWhenBehindVnet,

  /// ARM id of the application insights associated with this workspace.
  final String? applicationInsights,
  final List<String>? associatedWorkspaces,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ARM id of the container registry associated with this workspace.
  final String? containerRegistry,

  /// The description of this workspace.
  final String? description,

  /// Url for the discovery service to identify regional endpoints for machine learning experimentation services
  final String? discoveryUrl,
  final bool? enableDataIsolation,
  final bool? enableServiceSideCMKEncryption,
  final EncryptionPropertyResponse? encryption,

  /// Settings for feature store type workspace.
  final FeatureStoreSettingsResponse? featureStoreSettings,

  /// The friendly name for this workspace. This name in mutable
  final String? friendlyName,

  /// The flag to signal HBI data in the workspace and reduce diagnostic data collected by the service
  final bool? hbiWorkspace,
  final String? hubResourceId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

  /// The compute name for image build
  final String? imageBuildCompute,

  /// ARM id of the key vault associated with this workspace. This cannot be changed once the workspace has been created
  final String? keyVault,
  final String? kind,
  final String? location,

  /// Managed Network settings for a machine learning workspace.
  final ManagedNetworkSettingsResponse? managedNetwork,

  /// The URI associated with this workspace that machine learning flow must point at to set up tracking.
  final String? mlFlowTrackingUri,

  /// The name of the resource
  final String? name,

  /// The notebook info of Azure ML workspace.
  final NotebookResourceInfoResponse? notebookInfo,

  /// The user assigned identity resource id that represents the workspace identity.
  final String? primaryUserAssignedIdentity,

  /// The list of private endpoint connections in the workspace.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// Count of private connections in the workspace
  final int? privateLinkCount,

  /// Set to trigger the provisioning of the managed VNet with the default Options when creating a Workspace with the managed VNet enabled, or else it does nothing.
  final bool? provisionNetworkNow,

  /// The current deployment state of workspace resource. The provisioningState is to indicate states for resource provisioning.
  final String? provisioningState,

  /// Whether requests from Public Network are allowed.
  final String? publicNetworkAccess,

  /// Settings for serverless compute in a workspace
  final ServerlessComputeSettingsResponse? serverlessComputeSettings,

  /// The service managed resource settings.
  final ServiceManagedResourcesSettingsResponse?
  serviceManagedResourcesSettings,

  /// The name of the managed resource group created by workspace RP in customer subscription if the workspace is CMK workspace
  final String? serviceProvisionedResourceGroup,

  /// The list of shared private link resources in this workspace.
  final List<SharedPrivateLinkResourceResponse>? sharedPrivateLinkResources,

  /// Optional. This field is required to be implemented by the RP because AML is supporting more than one tier
  final SkuResponse? sku,

  /// ARM id of the storage account associated with this workspace. This cannot be changed once the workspace has been created
  final String? storageAccount,

  /// If the storage associated with the workspace has hierarchical namespace(HNS) enabled.
  final bool? storageHnsEnabled,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The auth mode used for accessing the system datastores of the workspace.
  final String? systemDatastoresAuthMode,
  final Map<String, String>? tags,

  /// The tenant id associated with this workspace.
  final String? tenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Enabling v1_legacy_mode may prevent you from using features provided by the v2 API.
  final bool? v1LegacyMode,

  /// WorkspaceHub's configuration object.
  final WorkspaceHubConfigResponse? workspaceHubConfig,

  /// The immutable id associated with this workspace.
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPublicAccessWhenBehindVnet': ?allowPublicAccessWhenBehindVnet,
      'applicationInsights': ?applicationInsights,
      'associatedWorkspaces': ?associatedWorkspaces,
      'azureApiVersion': ?azureApiVersion,
      'containerRegistry': ?containerRegistry,
      'description': ?description,
      'discoveryUrl': ?discoveryUrl,
      'enableDataIsolation': ?enableDataIsolation,
      'enableServiceSideCMKEncryption': ?enableServiceSideCMKEncryption,
      'encryption': ?encryption?.toMap(),
      'featureStoreSettings': ?featureStoreSettings?.toMap(),
      'friendlyName': ?friendlyName,
      'hbiWorkspace': ?hbiWorkspace,
      'hubResourceId': ?hubResourceId,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'imageBuildCompute': ?imageBuildCompute,
      'keyVault': ?keyVault,
      'kind': ?kind,
      'location': ?location,
      'managedNetwork': ?managedNetwork?.toMap(),
      'mlFlowTrackingUri': ?mlFlowTrackingUri,
      'name': ?name,
      'notebookInfo': ?notebookInfo?.toMap(),
      'primaryUserAssignedIdentity': ?primaryUserAssignedIdentity,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateLinkCount': ?privateLinkCount,
      'provisionNetworkNow': ?provisionNetworkNow,
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'serverlessComputeSettings': ?serverlessComputeSettings?.toMap(),
      'serviceManagedResourcesSettings': ?serviceManagedResourcesSettings
          ?.toMap(),
      'serviceProvisionedResourceGroup': ?serviceProvisionedResourceGroup,
      'sharedPrivateLinkResources': ?switch (sharedPrivateLinkResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SharedPrivateLinkResourceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sku': ?sku?.toMap(),
      'storageAccount': ?storageAccount,
      'storageHnsEnabled': ?storageHnsEnabled,
      'systemData': ?systemData?.toMap(),
      'systemDatastoresAuthMode': ?systemDatastoresAuthMode,
      'tags': ?tags,
      'tenantId': ?tenantId,
      'type': ?type,
      'v1LegacyMode': ?v1LegacyMode,
      'workspaceHubConfig': ?workspaceHubConfig?.toMap(),
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPublicAccessWhenBehindVnet: pulumi.decodeOptional(
        map['allowPublicAccessWhenBehindVnet'],
        pulumi.decodeBool,
      ),
      applicationInsights: pulumi.decodeOptional(
        map['applicationInsights'],
        pulumi.decodeString,
      ),
      associatedWorkspaces: pulumi.decodeOptional(
        map['associatedWorkspaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerRegistry: pulumi.decodeOptional(
        map['containerRegistry'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      discoveryUrl: pulumi.decodeOptional(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
      enableDataIsolation: pulumi.decodeOptional(
        map['enableDataIsolation'],
        pulumi.decodeBool,
      ),
      enableServiceSideCMKEncryption: pulumi.decodeOptional(
        map['enableServiceSideCMKEncryption'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionPropertyResponse.fromMap,
      ),
      featureStoreSettings: pulumi.decodeNullableObject(
        map['featureStoreSettings'],
        FeatureStoreSettingsResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hbiWorkspace: pulumi.decodeOptional(
        map['hbiWorkspace'],
        pulumi.decodeBool,
      ),
      hubResourceId: pulumi.decodeOptional(
        map['hubResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      imageBuildCompute: pulumi.decodeOptional(
        map['imageBuildCompute'],
        pulumi.decodeString,
      ),
      keyVault: pulumi.decodeOptional(map['keyVault'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedNetwork: pulumi.decodeNullableObject(
        map['managedNetwork'],
        ManagedNetworkSettingsResponse.fromMap,
      ),
      mlFlowTrackingUri: pulumi.decodeOptional(
        map['mlFlowTrackingUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notebookInfo: pulumi.decodeNullableObject(
        map['notebookInfo'],
        NotebookResourceInfoResponse.fromMap,
      ),
      primaryUserAssignedIdentity: pulumi.decodeOptional(
        map['primaryUserAssignedIdentity'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      privateLinkCount: pulumi.decodeOptional(
        map['privateLinkCount'],
        pulumi.decodeInt,
      ),
      provisionNetworkNow: pulumi.decodeOptional(
        map['provisionNetworkNow'],
        pulumi.decodeBool,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      serverlessComputeSettings: pulumi.decodeNullableObject(
        map['serverlessComputeSettings'],
        ServerlessComputeSettingsResponse.fromMap,
      ),
      serviceManagedResourcesSettings: pulumi.decodeNullableObject(
        map['serviceManagedResourcesSettings'],
        ServiceManagedResourcesSettingsResponse.fromMap,
      ),
      serviceProvisionedResourceGroup: pulumi.decodeOptional(
        map['serviceProvisionedResourceGroup'],
        pulumi.decodeString,
      ),
      sharedPrivateLinkResources: pulumi.decodeOptional(
        map['sharedPrivateLinkResources'],
        (value) => pulumi.decodeObjectList(
          value,
          SharedPrivateLinkResourceResponse.fromMap,
        ),
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      storageAccount: pulumi.decodeOptional(
        map['storageAccount'],
        pulumi.decodeString,
      ),
      storageHnsEnabled: pulumi.decodeOptional(
        map['storageHnsEnabled'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      systemDatastoresAuthMode: pulumi.decodeOptional(
        map['systemDatastoresAuthMode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      v1LegacyMode: pulumi.decodeOptional(
        map['v1LegacyMode'],
        pulumi.decodeBool,
      ),
      workspaceHubConfig: pulumi.decodeNullableObject(
        map['workspaceHubConfig'],
        WorkspaceHubConfigResponse.fromMap,
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
