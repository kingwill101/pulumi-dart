// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_property.dart';
import 'feature_store_settings.dart';
import 'managed_network_settings.dart';
import 'managed_service_identity.dart';
import 'serverless_compute_settings.dart';
import 'service_managed_resources_settings.dart';
import 'shared_private_link_resource.dart';
import 'sku.dart';
import 'workspace_hub_config.dart';

/// {@template pulumi_machinelearningservices_workspace_args_doc}
/// The set of arguments for Workspace.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_workspace_args_doc}
class const WorkspaceArgs({
  /// The flag to indicate whether to allow public access when behind VNet.
  final pulumi.Input<bool?>? allowPublicAccessWhenBehindVnet,

  /// ARM id of the application insights associated with this workspace.
  final pulumi.Input<String?>? applicationInsights,
  final pulumi.Input<List<String>?>? associatedWorkspaces,

  /// ARM id of the container registry associated with this workspace.
  final pulumi.Input<String?>? containerRegistry,

  /// The description of this workspace.
  final pulumi.Input<String?>? description,

  /// Url for the discovery service to identify regional endpoints for machine learning experimentation services
  final pulumi.Input<String?>? discoveryUrl,
  final pulumi.Input<bool?>? enableDataIsolation,
  final pulumi.Input<bool?>? enableServiceSideCMKEncryption,
  final pulumi.Input<EncryptionProperty?>? encryption,

  /// Settings for feature store type workspace.
  final pulumi.Input<FeatureStoreSettings?>? featureStoreSettings,

  /// The friendly name for this workspace. This name in mutable
  final pulumi.Input<String?>? friendlyName,

  /// The flag to signal HBI data in the workspace and reduce diagnostic data collected by the service
  final pulumi.Input<bool?>? hbiWorkspace,
  final pulumi.Input<String?>? hubResourceId,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The compute name for image build
  final pulumi.Input<String?>? imageBuildCompute,

  /// ARM id of the key vault associated with this workspace. This cannot be changed once the workspace has been created
  final pulumi.Input<String?>? keyVault,
  final pulumi.Input<String?>? kind,
  final pulumi.Input<String?>? location,

  /// Managed Network settings for a machine learning workspace.
  final pulumi.Input<ManagedNetworkSettings?>? managedNetwork,

  /// The user assigned identity resource id that represents the workspace identity.
  final pulumi.Input<String?>? primaryUserAssignedIdentity,

  /// Set to trigger the provisioning of the managed VNet with the default Options when creating a Workspace with the managed VNet enabled, or else it does nothing.
  final pulumi.Input<bool?>? provisionNetworkNow,

  /// Whether requests from Public Network are allowed.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Settings for serverless compute in a workspace
  final pulumi.Input<ServerlessComputeSettings?>? serverlessComputeSettings,

  /// The service managed resource settings.
  final pulumi.Input<ServiceManagedResourcesSettings?>?
  serviceManagedResourcesSettings,

  /// The list of shared private link resources in this workspace.
  final pulumi.Input<List<SharedPrivateLinkResource>?>?
  sharedPrivateLinkResources,

  /// Optional. This field is required to be implemented by the RP because AML is supporting more than one tier
  final pulumi.Input<Sku?>? sku,

  /// ARM id of the storage account associated with this workspace. This cannot be changed once the workspace has been created
  final pulumi.Input<String?>? storageAccount,

  /// The auth mode used for accessing the system datastores of the workspace.
  final pulumi.Input<dynamic>? systemDatastoresAuthMode,
  final pulumi.Input<Map<String, String>?>? tags,

  /// Enabling v1_legacy_mode may prevent you from using features provided by the v2 API.
  final pulumi.Input<bool?>? v1LegacyMode,

  /// WorkspaceHub's configuration object.
  final pulumi.Input<WorkspaceHubConfig?>? workspaceHubConfig,

  /// Azure Machine Learning Workspace Name
  final pulumi.Input<String?>? workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPublicAccessWhenBehindVnet': ?allowPublicAccessWhenBehindVnet,
      'applicationInsights': ?applicationInsights,
      'associatedWorkspaces': ?associatedWorkspaces,
      'containerRegistry': ?containerRegistry,
      'description': ?description,
      'discoveryUrl': ?discoveryUrl,
      'enableDataIsolation': ?enableDataIsolation,
      'enableServiceSideCMKEncryption': ?enableServiceSideCMKEncryption,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionProperty,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'featureStoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureStoreSettings,
            Map<String, dynamic>
          >(featureStoreSettings, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'hbiWorkspace': ?hbiWorkspace,
      'hubResourceId': ?hubResourceId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'imageBuildCompute': ?imageBuildCompute,
      'keyVault': ?keyVault,
      'kind': ?kind,
      'location': ?location,
      'managedNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNetworkSettings,
            Map<String, dynamic>
          >(managedNetwork, (value) => value.toMap()),
      'primaryUserAssignedIdentity': ?primaryUserAssignedIdentity,
      'provisionNetworkNow': ?provisionNetworkNow,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'serverlessComputeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessComputeSettings,
            Map<String, dynamic>
          >(serverlessComputeSettings, (value) => value.toMap()),
      'serviceManagedResourcesSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceManagedResourcesSettings,
            Map<String, dynamic>
          >(serviceManagedResourcesSettings, (value) => value.toMap()),
      'sharedPrivateLinkResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<SharedPrivateLinkResource>,
            List<Map<String, dynamic>>
          >(
            sharedPrivateLinkResources,
            (value) =>
                pulumi.Input.encodeList<
                  SharedPrivateLinkResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'storageAccount': ?storageAccount,
      'systemDatastoresAuthMode': ?systemDatastoresAuthMode,
      'tags': ?tags,
      'v1LegacyMode': ?v1LegacyMode,
      'workspaceHubConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceHubConfig,
            Map<String, dynamic>
          >(workspaceHubConfig, (value) => value.toMap()),
      'workspaceName': ?workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPublicAccessWhenBehindVnet: pulumi.decodeOptionalInput(
        map['allowPublicAccessWhenBehindVnet'],
        pulumi.decodeBool,
      ),
      applicationInsights: pulumi.decodeOptionalInput(
        map['applicationInsights'],
        pulumi.decodeString,
      ),
      associatedWorkspaces: pulumi.decodeOptionalInput(
        map['associatedWorkspaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerRegistry: pulumi.decodeOptionalInput(
        map['containerRegistry'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      discoveryUrl: pulumi.decodeOptionalInput(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
      enableDataIsolation: pulumi.decodeOptionalInput(
        map['enableDataIsolation'],
        pulumi.decodeBool,
      ),
      enableServiceSideCMKEncryption: pulumi.decodeOptionalInput(
        map['enableServiceSideCMKEncryption'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionProperty.fromMap,
      ),
      featureStoreSettings: pulumi.decodeOptionalObjectInput(
        map['featureStoreSettings'],
        FeatureStoreSettings.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hbiWorkspace: pulumi.decodeOptionalInput(
        map['hbiWorkspace'],
        pulumi.decodeBool,
      ),
      hubResourceId: pulumi.decodeOptionalInput(
        map['hubResourceId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      imageBuildCompute: pulumi.decodeOptionalInput(
        map['imageBuildCompute'],
        pulumi.decodeString,
      ),
      keyVault: pulumi.decodeOptionalInput(
        map['keyVault'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedNetwork: pulumi.decodeOptionalObjectInput(
        map['managedNetwork'],
        ManagedNetworkSettings.fromMap,
      ),
      primaryUserAssignedIdentity: pulumi.decodeOptionalInput(
        map['primaryUserAssignedIdentity'],
        pulumi.decodeString,
      ),
      provisionNetworkNow: pulumi.decodeOptionalInput(
        map['provisionNetworkNow'],
        pulumi.decodeBool,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverlessComputeSettings: pulumi.decodeOptionalObjectInput(
        map['serverlessComputeSettings'],
        ServerlessComputeSettings.fromMap,
      ),
      serviceManagedResourcesSettings: pulumi.decodeOptionalObjectInput(
        map['serviceManagedResourcesSettings'],
        ServiceManagedResourcesSettings.fromMap,
      ),
      sharedPrivateLinkResources: pulumi.decodeOptionalInput(
        map['sharedPrivateLinkResources'],
        (value) =>
            pulumi.decodeObjectList(value, SharedPrivateLinkResource.fromMap),
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      storageAccount: pulumi.decodeOptionalInput(
        map['storageAccount'],
        pulumi.decodeString,
      ),
      systemDatastoresAuthMode: pulumi.decodeOptionalInput(
        map['systemDatastoresAuthMode'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      v1LegacyMode: pulumi.decodeOptionalInput(
        map['v1LegacyMode'],
        pulumi.decodeBool,
      ),
      workspaceHubConfig: pulumi.decodeOptionalObjectInput(
        map['workspaceHubConfig'],
        WorkspaceHubConfig.fromMap,
      ),
      workspaceName: pulumi.decodeOptionalInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
