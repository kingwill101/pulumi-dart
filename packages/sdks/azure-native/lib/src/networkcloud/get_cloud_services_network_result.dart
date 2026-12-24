// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'egress_endpoint_response.dart';
import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCloudServicesNetwork.
class GetCloudServicesNetworkResult {
  /// The list of egress endpoints. This allows for connection from a Hybrid AKS cluster to the specified endpoint.
  final List<EgressEndpointResponse>? additionalEgressEndpoints;

  /// The list of resource IDs for the other Microsoft.NetworkCloud resources that have attached this network.
  final List<String>? associatedResourceIds;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The resource ID of the Network Cloud cluster this cloud services network is associated with.
  final String? clusterId;

  /// The more detailed status of the cloud services network.
  final String? detailedStatus;

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage;

  /// The indicator of whether the platform default endpoints are allowed for the egress traffic.
  final String? enableDefaultEgressEndpoints;

  /// The full list of additional and default egress endpoints that are currently enabled.
  final List<EgressEndpointResponse>? enabledEgressEndpoints;

  /// Resource ETag.
  final String? etag;

  /// The extended location of the cluster associated with the resource.
  final ExtendedLocationResponse? extendedLocation;

  /// Field Deprecated. These fields will be empty/omitted. The list of Hybrid AKS cluster resource IDs that are associated with this cloud services network.
  final List<String>? hybridAksClustersAssociatedIds;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The name of the interface that will be present in the virtual machine to represent this network.
  final String? interfaceName;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// The provisioning state of the cloud services network.
  final String? provisioningState;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Field Deprecated. These fields will be empty/omitted. The list of virtual machine resource IDs, excluding any Hybrid AKS virtual machines, that are currently using this cloud services network.
  final List<String>? virtualMachinesAssociatedIds;

  /// Creates a new [GetCloudServicesNetworkResult].
  /// [additionalEgressEndpoints] The list of egress endpoints. This allows for connection from a Hybrid AKS cluster to the specified endpoint.
  /// [associatedResourceIds] The list of resource IDs for the other Microsoft.NetworkCloud resources that have attached this network.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [clusterId] The resource ID of the Network Cloud cluster this cloud services network is associated with.
  /// [detailedStatus] The more detailed status of the cloud services network.
  /// [detailedStatusMessage] The descriptive message about the current detailed status.
  /// [enableDefaultEgressEndpoints] The indicator of whether the platform default endpoints are allowed for the egress traffic.
  /// [enabledEgressEndpoints] The full list of additional and default egress endpoints that are currently enabled.
  /// [etag] Resource ETag.
  /// [extendedLocation] The extended location of the cluster associated with the resource.
  /// [hybridAksClustersAssociatedIds] Field Deprecated. These fields will be empty/omitted. The list of Hybrid AKS cluster resource IDs that are associated with this cloud services network.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [interfaceName] The name of the interface that will be present in the virtual machine to represent this network.
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [provisioningState] The provisioning state of the cloud services network.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [virtualMachinesAssociatedIds] Field Deprecated. These fields will be empty/omitted. The list of virtual machine resource IDs, excluding any Hybrid AKS virtual machines, that are currently using this cloud services network.
  new({
    this.additionalEgressEndpoints,
    this.associatedResourceIds,
    this.azureApiVersion,
    this.clusterId,
    this.detailedStatus,
    this.detailedStatusMessage,
    String? enableDefaultEgressEndpoints,
    this.enabledEgressEndpoints,
    this.etag,
    this.extendedLocation,
    this.hybridAksClustersAssociatedIds,
    this.id,
    this.interfaceName,
    this.location,
    this.name,
    this.provisioningState,
    this.systemData,
    this.tags,
    this.type,
    this.virtualMachinesAssociatedIds,
  }) : enableDefaultEgressEndpoints = enableDefaultEgressEndpoints ?? 'True';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEgressEndpoints': ?switch (additionalEgressEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EgressEndpointResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'associatedResourceIds': ?associatedResourceIds,
      'azureApiVersion': ?azureApiVersion,
      'clusterId': ?clusterId,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'enableDefaultEgressEndpoints': ?enableDefaultEgressEndpoints,
      'enabledEgressEndpoints': ?switch (enabledEgressEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EgressEndpointResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'hybridAksClustersAssociatedIds': ?hybridAksClustersAssociatedIds,
      'id': ?id,
      'interfaceName': ?interfaceName,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualMachinesAssociatedIds': ?virtualMachinesAssociatedIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalEgressEndpoints: pulumi.decodeOptional(
        map['additionalEgressEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, EgressEndpointResponse.fromMap),
      ),
      associatedResourceIds: pulumi.decodeOptional(
        map['associatedResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      enableDefaultEgressEndpoints: pulumi.decodeOptional(
        map['enableDefaultEgressEndpoints'],
        pulumi.decodeString,
      ),
      enabledEgressEndpoints: pulumi.decodeOptional(
        map['enabledEgressEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, EgressEndpointResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hybridAksClustersAssociatedIds: pulumi.decodeOptional(
        map['hybridAksClustersAssociatedIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interfaceName: pulumi.decodeOptional(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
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
      virtualMachinesAssociatedIds: pulumi.decodeOptional(
        map['virtualMachinesAssociatedIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
