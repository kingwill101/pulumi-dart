// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'created_by_response.dart';
import 'default_catalog_properties_response.dart';
import 'enhanced_security_compliance_definition_response.dart';
import 'managed_identity_configuration_response.dart';
import 'private_endpoint_connection_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';
import 'workspace_custom_parameters_response.dart';
import 'workspace_properties_access_connector_response.dart';
import 'workspace_properties_encryption_response.dart';
import 'workspace_provider_authorization_response.dart';

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  /// Access Connector Resource that is going to be associated with Databricks Workspace. Not allowed in Serverless ComputeMode workspace.
  final WorkspacePropertiesAccessConnectorResponse? accessConnector,

  /// The workspace provider authorizations.
  final List<WorkspaceProviderAuthorizationResponse>? authorizations,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The workspace compute mode. Required on create, cannot be changed. Possible values include: 'Serverless', 'Hybrid'
  final String? computeMode,

  /// Indicates the Object ID, PUID and Application ID of entity that created the workspace.
  final CreatedByResponse? createdBy,

  /// Specifies the date and time when the workspace is created.
  final String? createdDateTime,

  /// Properties for Default Catalog configuration during workspace creation. Not allowed in Serverless ComputeMode workspace.
  final DefaultCatalogPropertiesResponse? defaultCatalog,

  /// Gets or Sets Default Storage Firewall configuration information. Not allowed in Serverless ComputeMode workspace.
  final String? defaultStorageFirewall,

  /// The resource Id of the managed disk encryption set. Not allowed in Serverless ComputeMode workspace.
  final String? diskEncryptionSetId,

  /// Encryption properties for databricks workspace. Supported in both Serverless and Hybrid ComputeMode workspace.
  final WorkspacePropertiesEncryptionResponse? encryption,

  /// Contains settings related to the Enhanced Security and Compliance Add-On. Supported in both Serverless and Hybrid ComputeMode workspace.
  final EnhancedSecurityComplianceDefinitionResponse?
  enhancedSecurityCompliance,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Indicates whether unity catalog enabled for the workspace or not. Set as true in Serverless ComputeMode workspace.
  final bool? isUcEnabled,

  /// The geo-location where the resource lives
  final String? location,

  /// The details of Managed Identity of Disk Encryption Set used for Managed Disk Encryption. Only returned in Hybrid ComputeMode workspace.
  final ManagedIdentityConfigurationResponse? managedDiskIdentity,

  /// The managed resource group Id. Required in Hybrid ComputeMode workspace. Not allowed in Serverless ComputeMode workspace.
  final String? managedResourceGroupId,

  /// The name of the resource
  final String? name,

  /// The workspace's custom parameters.
  final WorkspaceCustomParametersResponse? parameters,

  /// Private endpoint connections created on the workspace. Supported in both Serverless and Hybrid ComputeMode workspace.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// The workspace provisioning state.
  final String? provisioningState,

  /// The network access type for accessing workspace. Set value to disabled to access workspace only via private link. Used to configure front-end only private link for Serverless ComputeMode workspace.
  final String? publicNetworkAccess,

  /// Gets or sets a value indicating whether data plane (clusters) to control plane communication happen over private endpoint. Supported values are 'AllRules' and 'NoAzureDatabricksRules'. 'NoAzureServiceRules' value is for internal use only. Not allowed in Serverless ComputeMode workspace.
  final String? requiredNsgRules,

  /// The SKU of the resource.
  final SkuResponse? sku,

  /// The details of Managed Identity of Storage Account. Only returned in Hybrid ComputeMode workspace.
  final ManagedIdentityConfigurationResponse? storageAccountIdentity,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The blob URI where the UI definition file is located.
  final String? uiDefinitionUri,

  /// Indicates the Object ID, PUID and Application ID of entity that last updated the workspace.
  final CreatedByResponse? updatedBy,

  /// The unique identifier of the databricks workspace in databricks control plane.
  final String? workspaceId,

  /// The workspace URL which is of the format 'adb-{workspaceId}.{random}.azuredatabricks.net'
  final String? workspaceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConnector': ?accessConnector?.toMap(),
      'authorizations': ?switch (authorizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            WorkspaceProviderAuthorizationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'computeMode': ?computeMode,
      'createdBy': ?createdBy?.toMap(),
      'createdDateTime': ?createdDateTime,
      'defaultCatalog': ?defaultCatalog?.toMap(),
      'defaultStorageFirewall': ?defaultStorageFirewall,
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'encryption': ?encryption?.toMap(),
      'enhancedSecurityCompliance': ?enhancedSecurityCompliance?.toMap(),
      'id': ?id,
      'isUcEnabled': ?isUcEnabled,
      'location': ?location,
      'managedDiskIdentity': ?managedDiskIdentity?.toMap(),
      'managedResourceGroupId': ?managedResourceGroupId,
      'name': ?name,
      'parameters': ?parameters?.toMap(),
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
      'requiredNsgRules': ?requiredNsgRules,
      'sku': ?sku?.toMap(),
      'storageAccountIdentity': ?storageAccountIdentity?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uiDefinitionUri': ?uiDefinitionUri,
      'updatedBy': ?updatedBy?.toMap(),
      'workspaceId': ?workspaceId,
      'workspaceUrl': ?workspaceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConnector: pulumi.decodeNullableObject(
        map['accessConnector'],
        WorkspacePropertiesAccessConnectorResponse.fromMap,
      ),
      authorizations: pulumi.decodeOptional(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkspaceProviderAuthorizationResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      computeMode: pulumi.decodeOptional(
        map['computeMode'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeNullableObject(
        map['createdBy'],
        CreatedByResponse.fromMap,
      ),
      createdDateTime: pulumi.decodeOptional(
        map['createdDateTime'],
        pulumi.decodeString,
      ),
      defaultCatalog: pulumi.decodeNullableObject(
        map['defaultCatalog'],
        DefaultCatalogPropertiesResponse.fromMap,
      ),
      defaultStorageFirewall: pulumi.decodeOptional(
        map['defaultStorageFirewall'],
        pulumi.decodeString,
      ),
      diskEncryptionSetId: pulumi.decodeOptional(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        WorkspacePropertiesEncryptionResponse.fromMap,
      ),
      enhancedSecurityCompliance: pulumi.decodeNullableObject(
        map['enhancedSecurityCompliance'],
        EnhancedSecurityComplianceDefinitionResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isUcEnabled: pulumi.decodeOptional(map['isUcEnabled'], pulumi.decodeBool),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedDiskIdentity: pulumi.decodeNullableObject(
        map['managedDiskIdentity'],
        ManagedIdentityConfigurationResponse.fromMap,
      ),
      managedResourceGroupId: pulumi.decodeOptional(
        map['managedResourceGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeNullableObject(
        map['parameters'],
        WorkspaceCustomParametersResponse.fromMap,
      ),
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
      requiredNsgRules: pulumi.decodeOptional(
        map['requiredNsgRules'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      storageAccountIdentity: pulumi.decodeNullableObject(
        map['storageAccountIdentity'],
        ManagedIdentityConfigurationResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uiDefinitionUri: pulumi.decodeOptional(
        map['uiDefinitionUri'],
        pulumi.decodeString,
      ),
      updatedBy: pulumi.decodeNullableObject(
        map['updatedBy'],
        CreatedByResponse.fromMap,
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
      workspaceUrl: pulumi.decodeOptional(
        map['workspaceUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
