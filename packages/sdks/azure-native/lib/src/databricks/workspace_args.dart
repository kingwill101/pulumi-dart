// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_catalog_properties.dart';
import 'enhanced_security_compliance_definition.dart';
import 'sku.dart';
import 'workspace_custom_parameters.dart';
import 'workspace_properties_access_connector.dart';
import 'workspace_properties_encryption.dart';
import 'workspace_provider_authorization.dart';

/// {@template pulumi_databricks_workspace_args_doc}
/// The set of arguments for Workspace.
/// {@endtemplate}
/// {@macro pulumi_databricks_workspace_args_doc}
class const WorkspaceArgs({
  /// Access Connector Resource that is going to be associated with Databricks Workspace. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspacePropertiesAccessConnector?>? accessConnector,

  /// The workspace provider authorizations.
  final pulumi.Input<List<WorkspaceProviderAuthorization>?>? authorizations,

  /// The workspace compute mode. Required on create, cannot be changed. Possible values include: 'Serverless', 'Hybrid'
  final pulumi.Input<dynamic>? computeMode,

  /// Properties for Default Catalog configuration during workspace creation. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<DefaultCatalogProperties?>? defaultCatalog,

  /// Gets or Sets Default Storage Firewall configuration information. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<dynamic>? defaultStorageFirewall,

  /// Encryption properties for databricks workspace. Supported in both Serverless and Hybrid ComputeMode workspace.
  final pulumi.Input<WorkspacePropertiesEncryption?>? encryption,

  /// Contains settings related to the Enhanced Security and Compliance Add-On. Supported in both Serverless and Hybrid ComputeMode workspace.
  final pulumi.Input<EnhancedSecurityComplianceDefinition?>?
  enhancedSecurityCompliance,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The managed resource group Id. Required in Hybrid ComputeMode workspace. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<String?>? managedResourceGroupId,

  /// The workspace's custom parameters.
  final pulumi.Input<WorkspaceCustomParameters?>? parameters,

  /// The network access type for accessing workspace. Set value to disabled to access workspace only via private link. Used to configure front-end only private link for Serverless ComputeMode workspace.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// Gets or sets a value indicating whether data plane (clusters) to control plane communication happen over private endpoint. Supported values are 'AllRules' and 'NoAzureDatabricksRules'. 'NoAzureServiceRules' value is for internal use only. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<dynamic>? requiredNsgRules,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the resource.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The blob URI where the UI definition file is located.
  final pulumi.Input<String?>? uiDefinitionUri,

  /// The name of the workspace.
  final pulumi.Input<String?>? workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConnector':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspacePropertiesAccessConnector,
            Map<String, dynamic>
          >(accessConnector, (value) => value.toMap()),
      'authorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkspaceProviderAuthorization>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  WorkspaceProviderAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'computeMode': ?computeMode,
      'defaultCatalog':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultCatalogProperties,
            Map<String, dynamic>
          >(defaultCatalog, (value) => value.toMap()),
      'defaultStorageFirewall': ?defaultStorageFirewall,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspacePropertiesEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'enhancedSecurityCompliance':
          ?pulumi.Input.mapOptionalInputValue<
            EnhancedSecurityComplianceDefinition,
            Map<String, dynamic>
          >(enhancedSecurityCompliance, (value) => value.toMap()),
      'location': ?location,
      'managedResourceGroupId': ?managedResourceGroupId,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'publicNetworkAccess': ?publicNetworkAccess,
      'requiredNsgRules': ?requiredNsgRules,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'uiDefinitionUri': ?uiDefinitionUri,
      'workspaceName': ?workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConnector: pulumi.decodeOptionalObjectInput(
        map['accessConnector'],
        WorkspacePropertiesAccessConnector.fromMap,
      ),
      authorizations: pulumi.decodeOptionalInput(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkspaceProviderAuthorization.fromMap,
        ),
      ),
      computeMode: pulumi.decodeOptionalInput(
        map['computeMode'],
        (value) => value,
      ),
      defaultCatalog: pulumi.decodeOptionalObjectInput(
        map['defaultCatalog'],
        DefaultCatalogProperties.fromMap,
      ),
      defaultStorageFirewall: pulumi.decodeOptionalInput(
        map['defaultStorageFirewall'],
        (value) => value,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        WorkspacePropertiesEncryption.fromMap,
      ),
      enhancedSecurityCompliance: pulumi.decodeOptionalObjectInput(
        map['enhancedSecurityCompliance'],
        EnhancedSecurityComplianceDefinition.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceGroupId: pulumi.decodeOptionalInput(
        map['managedResourceGroupId'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        WorkspaceCustomParameters.fromMap,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      requiredNsgRules: pulumi.decodeOptionalInput(
        map['requiredNsgRules'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uiDefinitionUri: pulumi.decodeOptionalInput(
        map['uiDefinitionUri'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeOptionalInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
