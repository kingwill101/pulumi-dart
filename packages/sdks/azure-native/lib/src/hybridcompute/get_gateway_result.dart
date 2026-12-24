// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getGateway.
class const GetGatewayResult({
  /// Specifies the list of features that are enabled for this Gateway.
  final List<String>? allowedFeatures,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The endpoint fqdn for the Gateway.
  final String? gatewayEndpoint,

  /// A unique, immutable, identifier for the Gateway.
  final String? gatewayId,

  /// The type of the Gateway resource.
  final String? gatewayType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFeatures': ?allowedFeatures,
      'azureApiVersion': ?azureApiVersion,
      'gatewayEndpoint': ?gatewayEndpoint,
      'gatewayId': ?gatewayId,
      'gatewayType': ?gatewayType,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFeatures: pulumi.decodeOptional(
        map['allowedFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      gatewayEndpoint: pulumi.decodeOptional(
        map['gatewayEndpoint'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeOptional(map['gatewayId'], pulumi.decodeString),
      gatewayType: pulumi.decodeOptional(
        map['gatewayType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
    );
  }
}
