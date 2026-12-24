// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_subnet_response.dart';
import 'subnet_override_response.dart';
import 'subnet_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVirtualNetwork.
class const GetVirtualNetworkResult({
  /// The allowed subnets of the virtual network.
  final List<SubnetResponse>? allowedSubnets,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of the virtual network.
  final String? createdDate,

  /// The description of the virtual network.
  final String? description,

  /// The Microsoft.Network resource identifier of the virtual network.
  final String? externalProviderResourceId,

  /// The external subnet properties.
  final List<ExternalSubnetResponse>? externalSubnets,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning status of the resource.
  final String? provisioningState,

  /// The subnet overrides of the virtual network.
  final List<SubnetOverrideResponse>? subnetOverrides,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The unique immutable identifier of a resource (Guid).
  final String? uniqueIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedSubnets': ?switch (allowedSubnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'azureApiVersion': ?azureApiVersion,
      'createdDate': ?createdDate,
      'description': ?description,
      'externalProviderResourceId': ?externalProviderResourceId,
      'externalSubnets': ?switch (externalSubnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ExternalSubnetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'subnetOverrides': ?switch (subnetOverrides) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubnetOverrideResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uniqueIdentifier': ?uniqueIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSubnets: pulumi.decodeOptional(
        map['allowedSubnets'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      externalProviderResourceId: pulumi.decodeOptional(
        map['externalProviderResourceId'],
        pulumi.decodeString,
      ),
      externalSubnets: pulumi.decodeOptional(
        map['externalSubnets'],
        (value) =>
            pulumi.decodeObjectList(value, ExternalSubnetResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnetOverrides: pulumi.decodeOptional(
        map['subnetOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, SubnetOverrideResponse.fromMap),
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
      uniqueIdentifier: pulumi.decodeOptional(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
