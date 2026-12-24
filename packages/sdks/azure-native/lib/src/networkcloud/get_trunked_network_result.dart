// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTrunkedNetwork.
class GetTrunkedNetworkResult {
  /// The list of resource IDs for the other Microsoft.NetworkCloud resources that have attached this network.
  final List<String>? associatedResourceIds;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The resource ID of the Network Cloud cluster this trunked network is associated with.
  final String? clusterId;

  /// The more detailed status of the trunked network.
  final String? detailedStatus;

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage;

  /// Resource ETag.
  final String? etag;

  /// The extended location of the cluster associated with the resource.
  final ExtendedLocationResponse? extendedLocation;

  /// Field Deprecated. These fields will be empty/omitted. The list of Hybrid AKS cluster resource IDs that are associated with this trunked network.
  final List<String>? hybridAksClustersAssociatedIds;

  /// Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The network plugin type for Hybrid AKS.
  final String? hybridAksPluginType;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The default interface name for this trunked network in the virtual machine. This name can be overridden by the name supplied in the network attachment configuration of that virtual machine.
  final String? interfaceName;

  /// The list of resource IDs representing the Network Fabric isolation domains. It can be any combination of l2IsolationDomain and l3IsolationDomain resources.
  final List<String>? isolationDomainIds;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// The provisioning state of the trunked network.
  final String? provisioningState;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Field Deprecated. These fields will be empty/omitted. The list of virtual machine resource IDs, excluding any Hybrid AKS virtual machines, that are currently using this trunked network.
  final List<String>? virtualMachinesAssociatedIds;

  /// The list of vlans that are selected from the isolation domains for trunking.
  final List<double>? vlans;

  /// Creates a new [GetTrunkedNetworkResult].
  /// [associatedResourceIds] The list of resource IDs for the other Microsoft.NetworkCloud resources that have attached this network.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [clusterId] The resource ID of the Network Cloud cluster this trunked network is associated with.
  /// [detailedStatus] The more detailed status of the trunked network.
  /// [detailedStatusMessage] The descriptive message about the current detailed status.
  /// [etag] Resource ETag.
  /// [extendedLocation] The extended location of the cluster associated with the resource.
  /// [hybridAksClustersAssociatedIds] Field Deprecated. These fields will be empty/omitted. The list of Hybrid AKS cluster resource IDs that are associated with this trunked network.
  /// [hybridAksPluginType] Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The network plugin type for Hybrid AKS.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [interfaceName] The default interface name for this trunked network in the virtual machine. This name can be overridden by the name supplied in the network attachment configuration of that virtual machine.
  /// [isolationDomainIds] The list of resource IDs representing the Network Fabric isolation domains. It can be any combination of l2IsolationDomain and l3IsolationDomain resources.
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [provisioningState] The provisioning state of the trunked network.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [virtualMachinesAssociatedIds] Field Deprecated. These fields will be empty/omitted. The list of virtual machine resource IDs, excluding any Hybrid AKS virtual machines, that are currently using this trunked network.
  /// [vlans] The list of vlans that are selected from the isolation domains for trunking.
  new({
    this.associatedResourceIds,
    this.azureApiVersion,
    this.clusterId,
    this.detailedStatus,
    this.detailedStatusMessage,
    this.etag,
    this.extendedLocation,
    this.hybridAksClustersAssociatedIds,
    String? hybridAksPluginType,
    this.id,
    this.interfaceName,
    this.isolationDomainIds,
    this.location,
    this.name,
    this.provisioningState,
    this.systemData,
    this.tags,
    this.type,
    this.virtualMachinesAssociatedIds,
    this.vlans,
  }) : hybridAksPluginType = hybridAksPluginType ?? 'SRIOV';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedResourceIds': ?associatedResourceIds,
      'azureApiVersion': ?azureApiVersion,
      'clusterId': ?clusterId,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'hybridAksClustersAssociatedIds': ?hybridAksClustersAssociatedIds,
      'hybridAksPluginType': ?hybridAksPluginType,
      'id': ?id,
      'interfaceName': ?interfaceName,
      'isolationDomainIds': ?isolationDomainIds,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualMachinesAssociatedIds': ?virtualMachinesAssociatedIds,
      'vlans': ?vlans,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hybridAksClustersAssociatedIds: pulumi.decodeOptional(
        map['hybridAksClustersAssociatedIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hybridAksPluginType: pulumi.decodeOptional(
        map['hybridAksPluginType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interfaceName: pulumi.decodeOptional(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      isolationDomainIds: pulumi.decodeOptional(
        map['isolationDomainIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      vlans: pulumi.decodeOptional(
        map['vlans'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}
