// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_merge_info_response.dart';
import 'account_properties_account_status_response.dart';
import 'account_properties_endpoints_response.dart';
import 'account_properties_managed_resources_response.dart';
import 'account_sku_response.dart';
import 'cloud_connectors_response.dart';
import 'identity_response.dart';
import 'ingestion_storage_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAccount.
class GetAccountResult {
  /// Gets or sets the status of the account.
  final AccountPropertiesAccountStatusResponse? accountStatus;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// External Cloud Service connectors
  final CloudConnectorsResponse? cloudConnectors;

  /// Gets the time at which the entity was created.
  final String? createdAt;

  /// Gets the creator of the entity.
  final String? createdBy;

  /// Gets the creators of the entity's object id.
  final String? createdByObjectId;

  /// Gets the default domain in the account.
  final String? defaultDomain;

  /// The URIs that are the public endpoints of the account.
  final AccountPropertiesEndpointsResponse? endpoints;

  /// Gets or sets the friendly name.
  final String? friendlyName;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The Managed Identity of the resource
  final IdentityResponse? identity;

  /// Ingestion Storage Account Info
  final IngestionStorageResponse? ingestionStorage;

  /// The geo-location where the resource lives
  final String? location;

  /// Gets or sets the state of managed eventhub. If enabled managed eventhub will be created, if disabled the managed eventhub will be removed.
  final String? managedEventHubState;

  /// Gets or sets the managed resource group name
  final String? managedResourceGroupName;

  /// Gets the resource identifiers of the managed resources.
  final AccountPropertiesManagedResourcesResponse? managedResources;

  /// Gets or sets the public network access for managed resources.
  final String? managedResourcesPublicNetworkAccess;

  /// Gets or sets the Merge Info.
  final AccountMergeInfoResponse? mergeInfo;

  /// The name of the resource
  final String? name;

  /// Gets the private endpoint connections information.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// Gets or sets the state of the provisioning.
  final String? provisioningState;

  /// Gets or sets the public network access.
  final String? publicNetworkAccess;

  /// Gets or sets the Sku.
  final AccountSkuResponse? sku;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Gets or sets the state of tenant endpoint.
  final String? tenantEndpointState;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetAccountResult].
  /// [accountStatus] Gets or sets the status of the account.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [cloudConnectors] External Cloud Service connectors
  /// [createdAt] Gets the time at which the entity was created.
  /// [createdBy] Gets the creator of the entity.
  /// [createdByObjectId] Gets the creators of the entity's object id.
  /// [defaultDomain] Gets the default domain in the account.
  /// [endpoints] The URIs that are the public endpoints of the account.
  /// [friendlyName] Gets or sets the friendly name.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] The Managed Identity of the resource
  /// [ingestionStorage] Ingestion Storage Account Info
  /// [location] The geo-location where the resource lives
  /// [managedEventHubState] Gets or sets the state of managed eventhub. If enabled managed eventhub will be created, if disabled the managed eventhub will be removed.
  /// [managedResourceGroupName] Gets or sets the managed resource group name
  /// [managedResources] Gets the resource identifiers of the managed resources.
  /// [managedResourcesPublicNetworkAccess] Gets or sets the public network access for managed resources.
  /// [mergeInfo] Gets or sets the Merge Info.
  /// [name] The name of the resource
  /// [privateEndpointConnections] Gets the private endpoint connections information.
  /// [provisioningState] Gets or sets the state of the provisioning.
  /// [publicNetworkAccess] Gets or sets the public network access.
  /// [sku] Gets or sets the Sku.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [tenantEndpointState] Gets or sets the state of tenant endpoint.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.accountStatus,
    this.azureApiVersion,
    this.cloudConnectors,
    this.createdAt,
    this.createdBy,
    this.createdByObjectId,
    this.defaultDomain,
    this.endpoints,
    this.friendlyName,
    this.id,
    this.identity,
    this.ingestionStorage,
    this.location,
    String? managedEventHubState,
    this.managedResourceGroupName,
    this.managedResources,
    String? managedResourcesPublicNetworkAccess,
    this.mergeInfo,
    this.name,
    this.privateEndpointConnections,
    this.provisioningState,
    String? publicNetworkAccess,
    this.sku,
    this.systemData,
    this.tags,
    this.tenantEndpointState,
    this.type,
  }) : managedEventHubState = managedEventHubState ?? 'NotSpecified',
       managedResourcesPublicNetworkAccess =
           managedResourcesPublicNetworkAccess ?? 'NotSpecified',
       publicNetworkAccess = publicNetworkAccess ?? 'Enabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountStatus': ?accountStatus?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'cloudConnectors': ?cloudConnectors?.toMap(),
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'createdByObjectId': ?createdByObjectId,
      'defaultDomain': ?defaultDomain,
      'endpoints': ?endpoints?.toMap(),
      'friendlyName': ?friendlyName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'ingestionStorage': ?ingestionStorage?.toMap(),
      'location': ?location,
      'managedEventHubState': ?managedEventHubState,
      'managedResourceGroupName': ?managedResourceGroupName,
      'managedResources': ?managedResources?.toMap(),
      'managedResourcesPublicNetworkAccess':
          ?managedResourcesPublicNetworkAccess,
      'mergeInfo': ?mergeInfo?.toMap(),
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
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tenantEndpointState': ?tenantEndpointState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountStatus: pulumi.decodeNullableObject(
        map['accountStatus'],
        AccountPropertiesAccountStatusResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cloudConnectors: pulumi.decodeNullableObject(
        map['cloudConnectors'],
        CloudConnectorsResponse.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      createdByObjectId: pulumi.decodeOptional(
        map['createdByObjectId'],
        pulumi.decodeString,
      ),
      defaultDomain: pulumi.decodeOptional(
        map['defaultDomain'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeNullableObject(
        map['endpoints'],
        AccountPropertiesEndpointsResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      ingestionStorage: pulumi.decodeNullableObject(
        map['ingestionStorage'],
        IngestionStorageResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedEventHubState: pulumi.decodeOptional(
        map['managedEventHubState'],
        pulumi.decodeString,
      ),
      managedResourceGroupName: pulumi.decodeOptional(
        map['managedResourceGroupName'],
        pulumi.decodeString,
      ),
      managedResources: pulumi.decodeNullableObject(
        map['managedResources'],
        AccountPropertiesManagedResourcesResponse.fromMap,
      ),
      managedResourcesPublicNetworkAccess: pulumi.decodeOptional(
        map['managedResourcesPublicNetworkAccess'],
        pulumi.decodeString,
      ),
      mergeInfo: pulumi.decodeNullableObject(
        map['mergeInfo'],
        AccountMergeInfoResponse.fromMap,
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
      sku: pulumi.decodeNullableObject(map['sku'], AccountSkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantEndpointState: pulumi.decodeOptional(
        map['tenantEndpointState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
