// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_azure_devops_repo.dart';
import 'workspace_customer_managed_key.dart';
import 'workspace_github_repo.dart';
import 'workspace_identity.dart';

/// Input properties used for looking up and filtering Workspace resources.
class const WorkspaceState({
  /// An `azureDevopsRepo` block as defined below.
  final pulumi.Input<WorkspaceAzureDevopsRepo?>? azureDevopsRepo,

  /// Is Azure Active Directory Authentication the only way to authenticate with resources inside this synapse Workspace. Defaults to `false`.
  final pulumi.Input<bool?>? azureadAuthenticationOnly,

  /// Subnet ID used for computes in workspace Changing this forces a new resource to be created.
  final pulumi.Input<String?>? computeSubnetId,

  /// A map of Connectivity endpoints for this Synapse Workspace. Possible key values are `dev`, `sql`, `sqlOnDemand`, and `web`.
  final pulumi.Input<Map<String, String>?>? connectivityEndpoints,

  /// A `customerManagedKey` block as defined below.
  final pulumi.Input<WorkspaceCustomerManagedKey?>? customerManagedKey,

  /// Is data exfiltration protection enabled in this workspace? If set to `true`, `managedVirtualNetworkEnabled` must also be set to `true`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? dataExfiltrationProtectionEnabled,

  /// A `githubRepo` block as defined below.
  final pulumi.Input<WorkspaceGithubRepo?>? githubRepo,

  /// An `identity` block as defined below.
  final pulumi.Input<WorkspaceIdentity?>? identity,

  /// Allowed AAD Tenant Ids For Linking.
  final pulumi.Input<List<String>?>? linkingAllowedForAadTenantIds,

  /// Specifies the Azure Region where the synapse Workspace should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Workspace managed resource group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedResourceGroupName,

  /// Is Virtual Network enabled for all computes in this workspace? Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? managedVirtualNetworkEnabled,

  /// Specifies the name which should be used for this synapse Workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether public network access is allowed for the Cognitive Account. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The ID of purview account.
  final pulumi.Input<String?>? purviewId,

  /// Specifies the name of the Resource Group where the synapse Workspace should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Specifies The login name of the SQL administrator. Changing this forces a new resource to be created. If this is not provided `customerManagedKey` must be provided.
  final pulumi.Input<String?>? sqlAdministratorLogin,

  /// The Password associated with the `sqlAdministratorLogin` for the SQL administrator. If this is not provided `customerManagedKey` must be provided.
  final pulumi.Input<String?>? sqlAdministratorLoginPassword,

  /// Are pipelines (running as workspace's system assigned identity) allowed to access SQL pools?
  final pulumi.Input<bool?>? sqlIdentityControlEnabled,

  /// Specifies the ID of storage data lake gen2 filesystem resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageDataLakeGen2FilesystemId,

  /// A mapping of tags which should be assigned to the Synapse Workspace.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureDevopsRepo':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceAzureDevopsRepo,
            Map<String, dynamic>
          >(azureDevopsRepo, (value) => value.toMap()),
      'azureadAuthenticationOnly': ?azureadAuthenticationOnly,
      'computeSubnetId': ?computeSubnetId,
      'connectivityEndpoints': ?connectivityEndpoints,
      'customerManagedKey':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomerManagedKey,
            Map<String, dynamic>
          >(customerManagedKey, (value) => value.toMap()),
      'dataExfiltrationProtectionEnabled': ?dataExfiltrationProtectionEnabled,
      'githubRepo':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceGithubRepo,
            Map<String, dynamic>
          >(githubRepo, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'linkingAllowedForAadTenantIds': ?linkingAllowedForAadTenantIds,
      'location': ?location,
      'managedResourceGroupName': ?managedResourceGroupName,
      'managedVirtualNetworkEnabled': ?managedVirtualNetworkEnabled,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'purviewId': ?purviewId,
      'resourceGroupName': ?resourceGroupName,
      'sqlAdministratorLogin': ?sqlAdministratorLogin,
      'sqlAdministratorLoginPassword': ?sqlAdministratorLoginPassword,
      'sqlIdentityControlEnabled': ?sqlIdentityControlEnabled,
      'storageDataLakeGen2FilesystemId': ?storageDataLakeGen2FilesystemId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDevopsRepo: pulumi.decodeOptionalObjectInput(
        map['azureDevopsRepo'],
        WorkspaceAzureDevopsRepo.fromMap,
      ),
      azureadAuthenticationOnly: pulumi.decodeOptionalInput(
        map['azureadAuthenticationOnly'],
        pulumi.decodeBool,
      ),
      computeSubnetId: pulumi.decodeOptionalInput(
        map['computeSubnetId'],
        pulumi.decodeString,
      ),
      connectivityEndpoints: pulumi.decodeOptionalInput(
        map['connectivityEndpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customerManagedKey: pulumi.decodeOptionalObjectInput(
        map['customerManagedKey'],
        WorkspaceCustomerManagedKey.fromMap,
      ),
      dataExfiltrationProtectionEnabled: pulumi.decodeOptionalInput(
        map['dataExfiltrationProtectionEnabled'],
        pulumi.decodeBool,
      ),
      githubRepo: pulumi.decodeOptionalObjectInput(
        map['githubRepo'],
        WorkspaceGithubRepo.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        WorkspaceIdentity.fromMap,
      ),
      linkingAllowedForAadTenantIds: pulumi.decodeOptionalInput(
        map['linkingAllowedForAadTenantIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceGroupName: pulumi.decodeOptionalInput(
        map['managedResourceGroupName'],
        pulumi.decodeString,
      ),
      managedVirtualNetworkEnabled: pulumi.decodeOptionalInput(
        map['managedVirtualNetworkEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      purviewId: pulumi.decodeOptionalInput(
        map['purviewId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlAdministratorLogin: pulumi.decodeOptionalInput(
        map['sqlAdministratorLogin'],
        pulumi.decodeString,
      ),
      sqlAdministratorLoginPassword: pulumi.decodeOptionalInput(
        map['sqlAdministratorLoginPassword'],
        pulumi.decodeString,
      ),
      sqlIdentityControlEnabled: pulumi.decodeOptionalInput(
        map['sqlIdentityControlEnabled'],
        pulumi.decodeBool,
      ),
      storageDataLakeGen2FilesystemId: pulumi.decodeOptionalInput(
        map['storageDataLakeGen2FilesystemId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
