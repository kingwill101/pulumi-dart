// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_acls_response.dart';
import 'pns_credentials_response.dart';
import 'private_endpoint_connection_resource_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNamespace.
class GetNamespaceResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Time when the namespace was created.
  final String? createdAt;

  /// Gets or sets whether or not the namespace is set as Critical.
  final bool? critical;

  /// Deprecated.
  final String? dataCenter;

  /// Gets or sets whether or not the namespace is currently enabled.
  final bool? enabled;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The geo-location where the resource lives
  final String? location;

  /// Azure Insights Metrics id.
  final String? metricId;

  /// The name of the resource
  final String? name;

  /// Defines values for NamespaceType.
  final String? namespaceType;

  /// A collection of network authorization rules.
  final NetworkAclsResponse? networkAcls;

  /// Collection of Notification Hub or Notification Hub Namespace PNS credentials.
  final PnsCredentialsResponse? pnsCredentials;

  /// Private Endpoint Connections for namespace
  final List<PrivateEndpointConnectionResourceResponse>?
  privateEndpointConnections;

  /// Defines values for OperationProvisioningState.
  final String? provisioningState;

  /// Type of public network access.
  final String? publicNetworkAccess;

  /// Region. The value is always set to the same value as Namespace.Location, so we are deprecating
  /// this property.
  final String? region;

  /// Allowed replication region
  final String? replicationRegion;

  /// Gets or sets scaleUnit where the namespace gets created
  final String? scaleUnit;

  /// Gets or sets endpoint you can use to perform NotificationHub
  /// operations.
  final String? serviceBusEndpoint;

  /// The Sku description for a namespace
  final SkuResponse? sku;

  /// Namespace status.
  final String? status;

  /// Namespace subscription id.
  final String? subscriptionId;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Time when the namespace was updated.
  final String? updatedAt;

  /// Namespace SKU name.
  final String? zoneRedundancy;

  /// Creates a new [GetNamespaceResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [createdAt] Time when the namespace was created.
  /// [critical] Gets or sets whether or not the namespace is set as Critical.
  /// [dataCenter] Deprecated.
  /// [enabled] Gets or sets whether or not the namespace is currently enabled.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [location] The geo-location where the resource lives
  /// [metricId] Azure Insights Metrics id.
  /// [name] The name of the resource
  /// [namespaceType] Defines values for NamespaceType.
  /// [networkAcls] A collection of network authorization rules.
  /// [pnsCredentials] Collection of Notification Hub or Notification Hub Namespace PNS credentials.
  /// [privateEndpointConnections] Private Endpoint Connections for namespace
  /// [provisioningState] Defines values for OperationProvisioningState.
  /// [publicNetworkAccess] Type of public network access.
  /// [region] Region. The value is always set to the same value as Namespace.Location, so we are deprecating
  /// [replicationRegion] Allowed replication region
  /// [scaleUnit] Gets or sets scaleUnit where the namespace gets created
  /// [serviceBusEndpoint] Gets or sets endpoint you can use to perform NotificationHub
  /// [sku] The Sku description for a namespace
  /// [status] Namespace status.
  /// [subscriptionId] Namespace subscription id.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [updatedAt] Time when the namespace was updated.
  /// [zoneRedundancy] Namespace SKU name.
  new({
    this.azureApiVersion,
    this.createdAt,
    this.critical,
    this.dataCenter,
    this.enabled,
    this.id,
    this.location,
    this.metricId,
    this.name,
    this.namespaceType,
    this.networkAcls,
    this.pnsCredentials,
    this.privateEndpointConnections,
    this.provisioningState,
    String? publicNetworkAccess,
    this.region,
    this.replicationRegion,
    this.scaleUnit,
    this.serviceBusEndpoint,
    this.sku,
    this.status,
    this.subscriptionId,
    this.systemData,
    this.tags,
    this.type,
    this.updatedAt,
    String? zoneRedundancy,
  }) : publicNetworkAccess = publicNetworkAccess ?? 'Enabled',
       zoneRedundancy = zoneRedundancy ?? 'Disabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdAt': ?createdAt,
      'critical': ?critical,
      'dataCenter': ?dataCenter,
      'enabled': ?enabled,
      'id': ?id,
      'location': ?location,
      'metricId': ?metricId,
      'name': ?name,
      'namespaceType': ?namespaceType,
      'networkAcls': ?networkAcls?.toMap(),
      'pnsCredentials': ?pnsCredentials?.toMap(),
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResourceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'region': ?region,
      'replicationRegion': ?replicationRegion,
      'scaleUnit': ?scaleUnit,
      'serviceBusEndpoint': ?serviceBusEndpoint,
      'sku': ?sku?.toMap(),
      'status': ?status,
      'subscriptionId': ?subscriptionId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'zoneRedundancy': ?zoneRedundancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      critical: pulumi.decodeOptional(map['critical'], pulumi.decodeBool),
      dataCenter: pulumi.decodeOptional(map['dataCenter'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metricId: pulumi.decodeOptional(map['metricId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceType: pulumi.decodeOptional(
        map['namespaceType'],
        pulumi.decodeString,
      ),
      networkAcls: pulumi.decodeNullableObject(
        map['networkAcls'],
        NetworkAclsResponse.fromMap,
      ),
      pnsCredentials: pulumi.decodeNullableObject(
        map['pnsCredentials'],
        PnsCredentialsResponse.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResourceResponse.fromMap,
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
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicationRegion: pulumi.decodeOptional(
        map['replicationRegion'],
        pulumi.decodeString,
      ),
      scaleUnit: pulumi.decodeOptional(map['scaleUnit'], pulumi.decodeString),
      serviceBusEndpoint: pulumi.decodeOptional(
        map['serviceBusEndpoint'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      zoneRedundancy: pulumi.decodeOptional(
        map['zoneRedundancy'],
        pulumi.decodeString,
      ),
    );
  }
}
