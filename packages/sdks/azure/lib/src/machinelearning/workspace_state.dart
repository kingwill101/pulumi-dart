// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_encryption.dart';
import 'workspace_feature_store.dart';
import 'workspace_identity.dart';
import 'workspace_managed_network.dart';
import 'workspace_serverless_compute.dart';

/// Input properties used for looking up and filtering Workspace resources.
class const WorkspaceState({
  /// The ID of the Application Insights associated with this Machine Learning Workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationInsightsId,

  /// The ID of the container registry associated with this Machine Learning Workspace. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `adminEnabled` should be `true` in order to associate the Container Registry to this Machine Learning Workspace.
  final pulumi.Input<String?>? containerRegistryId,

  /// The description of this Machine Learning Workspace.
  final pulumi.Input<String?>? description,

  /// The url for the discovery service to identify regional endpoints for machine learning experimentation services.
  final pulumi.Input<String?>? discoveryUrl,

  /// An `encryption` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<WorkspaceEncryption?>? encryption,

  /// A `featureStore` block as defined below.
  final pulumi.Input<WorkspaceFeatureStore?>? featureStore,

  /// Display name for this Machine Learning Workspace.
  final pulumi.Input<String?>? friendlyName,

  /// Flag to signal High Business Impact (HBI) data in the workspace and reduce diagnostic data collected by the service. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? highBusinessImpact,

  /// An `identity` block as defined below.
  final pulumi.Input<WorkspaceIdentity?>? identity,

  /// The compute name for image build of the Machine Learning Workspace.
  final pulumi.Input<String?>? imageBuildComputeName,

  /// The ID of key vault associated with this Machine Learning Workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? keyVaultId,

  /// The type of the Workspace. Possible values are `Default`, `FeatureStore`. Defaults to `Default`
  final pulumi.Input<String?>? kind,

  /// Specifies the supported Azure location where the Machine Learning Workspace should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `managedNetwork` block as defined below.
  final pulumi.Input<WorkspaceManagedNetwork?>? managedNetwork,

  /// Specifies the name of the Machine Learning Workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The user assigned identity id that represents the workspace identity.
  final pulumi.Input<String?>? primaryUserAssignedIdentity,

  /// Enable public access when this Machine Learning Workspace is behind VNet. Defaults to `true`.
  ///
  /// &gt; **Note:** `publicAccessBehindVirtualNetworkEnabled` is deprecated and will be removed in favour of the property `publicNetworkAccessEnabled`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// Specifies the name of the Resource Group in which the Machine Learning Workspace should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `serverlessCompute` block as defined below.
  final pulumi.Input<WorkspaceServerlessCompute?>? serverlessCompute,

  /// Whether to enable service-side encryption with customer-managed keys (CMK). Default to `false`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Setting `serviceSideEncryptionEnabled` requires the `encryption` block to be set. When you use service-side encryption, Azure charges will continue to accrue during the soft delete retention period.
  final pulumi.Input<bool?>? serviceSideEncryptionEnabled,

  /// SKU/edition of the Machine Learning Workspace, possible values are `Free`, `Basic`, `Standard` and `Premium`. Defaults to `Basic`.
  final pulumi.Input<String?>? skuName,

  /// The access type for the system storage account. Possible values are `AccessKey` and `Identity`. Defaults to `AccessKey`.
  final pulumi.Input<String?>? storageAccountAccessType,

  /// The ID of the Storage Account associated with this Machine Learning Workspace. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `accountTier` cannot be `Premium` in order to associate the Storage Account to this Machine Learning Workspace.
  final pulumi.Input<String?>? storageAccountId,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Enable V1 API features, enabling `v1LegacyMode` may prevent you from using features provided by the v2 API. Defaults to `false`.
  final pulumi.Input<bool?>? v1LegacyModeEnabled,

  /// The immutable id associated with this workspace.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInsightsId': ?applicationInsightsId,
      'containerRegistryId': ?containerRegistryId,
      'description': ?description,
      'discoveryUrl': ?discoveryUrl,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'featureStore':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceFeatureStore,
            Map<String, dynamic>
          >(featureStore, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'highBusinessImpact': ?highBusinessImpact,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'imageBuildComputeName': ?imageBuildComputeName,
      'keyVaultId': ?keyVaultId,
      'kind': ?kind,
      'location': ?location,
      'managedNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceManagedNetwork,
            Map<String, dynamic>
          >(managedNetwork, (value) => value.toMap()),
      'name': ?name,
      'primaryUserAssignedIdentity': ?primaryUserAssignedIdentity,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': ?resourceGroupName,
      'serverlessCompute':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceServerlessCompute,
            Map<String, dynamic>
          >(serverlessCompute, (value) => value.toMap()),
      'serviceSideEncryptionEnabled': ?serviceSideEncryptionEnabled,
      'skuName': ?skuName,
      'storageAccountAccessType': ?storageAccountAccessType,
      'storageAccountId': ?storageAccountId,
      'tags': ?tags,
      'v1LegacyModeEnabled': ?v1LegacyModeEnabled,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInsightsId: pulumi.decodeOptionalInput(
        map['applicationInsightsId'],
        pulumi.decodeString,
      ),
      containerRegistryId: pulumi.decodeOptionalInput(
        map['containerRegistryId'],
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
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        WorkspaceEncryption.fromMap,
      ),
      featureStore: pulumi.decodeOptionalObjectInput(
        map['featureStore'],
        WorkspaceFeatureStore.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      highBusinessImpact: pulumi.decodeOptionalInput(
        map['highBusinessImpact'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        WorkspaceIdentity.fromMap,
      ),
      imageBuildComputeName: pulumi.decodeOptionalInput(
        map['imageBuildComputeName'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedNetwork: pulumi.decodeOptionalObjectInput(
        map['managedNetwork'],
        WorkspaceManagedNetwork.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryUserAssignedIdentity: pulumi.decodeOptionalInput(
        map['primaryUserAssignedIdentity'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverlessCompute: pulumi.decodeOptionalObjectInput(
        map['serverlessCompute'],
        WorkspaceServerlessCompute.fromMap,
      ),
      serviceSideEncryptionEnabled: pulumi.decodeOptionalInput(
        map['serviceSideEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      storageAccountAccessType: pulumi.decodeOptionalInput(
        map['storageAccountAccessType'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      v1LegacyModeEnabled: pulumi.decodeOptionalInput(
        map['v1LegacyModeEnabled'],
        pulumi.decodeBool,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
