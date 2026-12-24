// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVirtualNetworkLink.
class const GetVirtualNetworkLinkResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ETag of the virtual network link.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The Azure Region where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the resource. This is a read-only property and any attempt to set this value will be ignored.
  final String? provisioningState,

  /// Is auto-registration of virtual machine records in the virtual network in the Private DNS zone enabled?
  final bool? registrationEnabled,

  /// The resolution policy on the virtual network link. Only applicable for virtual network links to privatelink zones, and for A,AAAA,CNAME queries. When set to 'NxDomainRedirect', Azure DNS resolver falls back to public resolution if private dns query resolution results in non-existent domain response.
  final String? resolutionPolicy,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The reference of the virtual network.
  final SubResourceResponse? virtualNetwork,

  /// The status of the virtual network link to the Private DNS zone. Possible values are 'InProgress' and 'Done'. This is a read-only property and any attempt to set this value will be ignored.
  final String? virtualNetworkLinkState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'registrationEnabled': ?registrationEnabled,
      'resolutionPolicy': ?resolutionPolicy,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualNetwork': ?virtualNetwork?.toMap(),
      'virtualNetworkLinkState': ?virtualNetworkLinkState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      registrationEnabled: pulumi.decodeOptional(
        map['registrationEnabled'],
        pulumi.decodeBool,
      ),
      resolutionPolicy: pulumi.decodeOptional(
        map['resolutionPolicy'],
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
      virtualNetwork: pulumi.decodeNullableObject(
        map['virtualNetwork'],
        SubResourceResponse.fromMap,
      ),
      virtualNetworkLinkState: pulumi.decodeOptional(
        map['virtualNetworkLinkState'],
        pulumi.decodeString,
      ),
    );
  }
}
