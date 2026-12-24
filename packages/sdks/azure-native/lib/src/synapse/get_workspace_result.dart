// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'csp_workspace_admin_properties_response.dart';
import 'data_lake_storage_account_details_response.dart';
import 'encryption_details_response.dart';
import 'managed_identity_response.dart';
import 'managed_virtual_network_settings_response.dart';
import 'private_endpoint_connection_response.dart';
import 'purview_configuration_response.dart';
import 'virtual_network_profile_response.dart';
import 'workspace_repository_configuration_response.dart';

/// Result data returned by getWorkspace.
class GetWorkspaceResult {
  /// The ADLA resource ID.
  final String? adlaResourceId;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Connectivity endpoints
  final Map<String, String>? connectivityEndpoints;

  /// Initial workspace AAD admin properties for a CSP subscription
  final CspWorkspaceAdminPropertiesResponse? cspWorkspaceAdminProperties;

  /// Workspace default data lake storage account details
  final DataLakeStorageAccountDetailsResponse? defaultDataLakeStorage;

  /// The encryption details of the workspace
  final EncryptionDetailsResponse? encryption;

  /// Workspace level configs and feature flags
  final dynamic extraProperties;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Identity of the workspace
  final ManagedIdentityResponse? identity;

  /// The geo-location where the resource lives
  final String? location;

  /// Workspace managed resource group. The resource group name uniquely identifies the resource group within the user subscriptionId. The resource group name must be no longer than 90 characters long, and must be alphanumeric characters (Char.IsLetterOrDigit()) and '-', '_', '(', ')' and'.'. Note that the name cannot end with '.'
  final String? managedResourceGroupName;

  /// Setting this to 'default' will ensure that all compute for this workspace is in a virtual network managed on behalf of the user.
  final String? managedVirtualNetwork;

  /// Managed Virtual Network Settings
  final ManagedVirtualNetworkSettingsResponse? managedVirtualNetworkSettings;

  /// The name of the resource
  final String? name;

  /// Private endpoint connections to the workspace
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// Resource provisioning state
  final String? provisioningState;

  /// Enable or Disable public network access to workspace
  final String? publicNetworkAccess;

  /// Purview Configuration
  final PurviewConfigurationResponse? purviewConfiguration;

  /// Workspace settings
  final Map<String, dynamic>? settings;

  /// Login for workspace SQL active directory administrator
  final String? sqlAdministratorLogin;

  /// SQL administrator login password
  final String? sqlAdministratorLoginPassword;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Is trustedServiceBypassEnabled for the workspace
  final bool? trustedServiceBypassEnabled;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Virtual Network profile
  final VirtualNetworkProfileResponse? virtualNetworkProfile;

  /// Git integration settings
  final WorkspaceRepositoryConfigurationResponse?
  workspaceRepositoryConfiguration;

  /// The workspace unique identifier
  final String? workspaceUID;

  /// Creates a new [GetWorkspaceResult].
  /// [adlaResourceId] The ADLA resource ID.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [connectivityEndpoints] Connectivity endpoints
  /// [cspWorkspaceAdminProperties] Initial workspace AAD admin properties for a CSP subscription
  /// [defaultDataLakeStorage] Workspace default data lake storage account details
  /// [encryption] The encryption details of the workspace
  /// [extraProperties] Workspace level configs and feature flags
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] Identity of the workspace
  /// [location] The geo-location where the resource lives
  /// [managedResourceGroupName] Workspace managed resource group. The resource group name uniquely identifies the resource group within the user subscriptionId. The resource group name must be no longer than 90 characters long, and must be alphanumeric characters (Char.IsLetterOrDigit()) and '-', '_', '(', ')' and'.'. Note that the name cannot end with '.'
  /// [managedVirtualNetwork] Setting this to 'default' will ensure that all compute for this workspace is in a virtual network managed on behalf of the user.
  /// [managedVirtualNetworkSettings] Managed Virtual Network Settings
  /// [name] The name of the resource
  /// [privateEndpointConnections] Private endpoint connections to the workspace
  /// [provisioningState] Resource provisioning state
  /// [publicNetworkAccess] Enable or Disable public network access to workspace
  /// [purviewConfiguration] Purview Configuration
  /// [settings] Workspace settings
  /// [sqlAdministratorLogin] Login for workspace SQL active directory administrator
  /// [sqlAdministratorLoginPassword] SQL administrator login password
  /// [tags] Resource tags.
  /// [trustedServiceBypassEnabled] Is trustedServiceBypassEnabled for the workspace
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [virtualNetworkProfile] Virtual Network profile
  /// [workspaceRepositoryConfiguration] Git integration settings
  /// [workspaceUID] The workspace unique identifier
  new({
    this.adlaResourceId,
    this.azureApiVersion,
    this.connectivityEndpoints,
    this.cspWorkspaceAdminProperties,
    this.defaultDataLakeStorage,
    this.encryption,
    this.extraProperties,
    this.id,
    this.identity,
    this.location,
    this.managedResourceGroupName,
    this.managedVirtualNetwork,
    this.managedVirtualNetworkSettings,
    this.name,
    this.privateEndpointConnections,
    this.provisioningState,
    String? publicNetworkAccess,
    this.purviewConfiguration,
    this.settings,
    this.sqlAdministratorLogin,
    this.sqlAdministratorLoginPassword,
    this.tags,
    bool? trustedServiceBypassEnabled,
    this.type,
    this.virtualNetworkProfile,
    this.workspaceRepositoryConfiguration,
    this.workspaceUID,
  }) : publicNetworkAccess = publicNetworkAccess ?? 'Enabled',
       trustedServiceBypassEnabled = trustedServiceBypassEnabled ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adlaResourceId': ?adlaResourceId,
      'azureApiVersion': ?azureApiVersion,
      'connectivityEndpoints': ?connectivityEndpoints,
      'cspWorkspaceAdminProperties': ?cspWorkspaceAdminProperties?.toMap(),
      'defaultDataLakeStorage': ?defaultDataLakeStorage?.toMap(),
      'encryption': ?encryption?.toMap(),
      'extraProperties': ?extraProperties,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'managedResourceGroupName': ?managedResourceGroupName,
      'managedVirtualNetwork': ?managedVirtualNetwork,
      'managedVirtualNetworkSettings': ?managedVirtualNetworkSettings?.toMap(),
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'purviewConfiguration': ?purviewConfiguration?.toMap(),
      'settings': ?settings,
      'sqlAdministratorLogin': ?sqlAdministratorLogin,
      'sqlAdministratorLoginPassword': ?sqlAdministratorLoginPassword,
      'tags': ?tags,
      'trustedServiceBypassEnabled': ?trustedServiceBypassEnabled,
      'type': ?type,
      'virtualNetworkProfile': ?virtualNetworkProfile?.toMap(),
      'workspaceRepositoryConfiguration': ?workspaceRepositoryConfiguration
          ?.toMap(),
      'workspaceUID': ?workspaceUID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adlaResourceId: pulumi.decodeOptional(
        map['adlaResourceId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectivityEndpoints: pulumi.decodeOptional(
        map['connectivityEndpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cspWorkspaceAdminProperties: pulumi.decodeNullableObject(
        map['cspWorkspaceAdminProperties'],
        CspWorkspaceAdminPropertiesResponse.fromMap,
      ),
      defaultDataLakeStorage: pulumi.decodeNullableObject(
        map['defaultDataLakeStorage'],
        DataLakeStorageAccountDetailsResponse.fromMap,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionDetailsResponse.fromMap,
      ),
      extraProperties: pulumi.decodeOptional(
        map['extraProperties'],
        (value) => value,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedResourceGroupName: pulumi.decodeOptional(
        map['managedResourceGroupName'],
        pulumi.decodeString,
      ),
      managedVirtualNetwork: pulumi.decodeOptional(
        map['managedVirtualNetwork'],
        pulumi.decodeString,
      ),
      managedVirtualNetworkSettings: pulumi.decodeNullableObject(
        map['managedVirtualNetworkSettings'],
        ManagedVirtualNetworkSettingsResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      purviewConfiguration: pulumi.decodeNullableObject(
        map['purviewConfiguration'],
        PurviewConfigurationResponse.fromMap,
      ),
      settings: pulumi.decodeOptional(
        map['settings'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      sqlAdministratorLogin: pulumi.decodeOptional(
        map['sqlAdministratorLogin'],
        pulumi.decodeString,
      ),
      sqlAdministratorLoginPassword: pulumi.decodeOptional(
        map['sqlAdministratorLoginPassword'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedServiceBypassEnabled: pulumi.decodeOptional(
        map['trustedServiceBypassEnabled'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkProfile: pulumi.decodeNullableObject(
        map['virtualNetworkProfile'],
        VirtualNetworkProfileResponse.fromMap,
      ),
      workspaceRepositoryConfiguration: pulumi.decodeNullableObject(
        map['workspaceRepositoryConfiguration'],
        WorkspaceRepositoryConfigurationResponse.fromMap,
      ),
      workspaceUID: pulumi.decodeOptional(
        map['workspaceUID'],
        pulumi.decodeString,
      ),
    );
  }
}
