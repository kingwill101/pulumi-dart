// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getAPICollectionByAzureApiManagementService.
class const GetAPICollectionByAzureApiManagementServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The base URI for this API collection. All endpoints of this API collection extend this base URI.
  final String? baseUrl,

  /// The resource Id of the resource from where this API collection was discovered.
  final String? discoveredVia,

  /// The display name of the API collection.
  final String? displayName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The number of API endpoints discovered in this API collection.
  final double? numberOfApiEndpoints,

  /// The number of API endpoints in this API collection which are exposing sensitive data in their requests and/or responses.
  final double? numberOfApiEndpointsWithSensitiveDataExposed,

  /// The number of API endpoints in this API collection for which API traffic from the internet was observed.
  final double? numberOfExternalApiEndpoints,

  /// The number of API endpoints in this API collection that have not received any API traffic in the last 30 days.
  final double? numberOfInactiveApiEndpoints,

  /// The number of API endpoints in this API collection that are unauthenticated.
  final double? numberOfUnauthenticatedApiEndpoints,

  /// Gets the provisioning state of the API collection.
  final String? provisioningState,

  /// The highest priority sensitivity label from Microsoft Purview in this API collection.
  final String? sensitivityLabel,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'baseUrl': ?baseUrl,
      'discoveredVia': ?discoveredVia,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'numberOfApiEndpoints': ?numberOfApiEndpoints,
      'numberOfApiEndpointsWithSensitiveDataExposed':
          ?numberOfApiEndpointsWithSensitiveDataExposed,
      'numberOfExternalApiEndpoints': ?numberOfExternalApiEndpoints,
      'numberOfInactiveApiEndpoints': ?numberOfInactiveApiEndpoints,
      'numberOfUnauthenticatedApiEndpoints':
          ?numberOfUnauthenticatedApiEndpoints,
      'provisioningState': ?provisioningState,
      'sensitivityLabel': ?sensitivityLabel,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      baseUrl: pulumi.decodeOptional(map['baseUrl'], pulumi.decodeString),
      discoveredVia: pulumi.decodeOptional(
        map['discoveredVia'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numberOfApiEndpoints: pulumi.decodeOptional(
        map['numberOfApiEndpoints'],
        pulumi.decodeNumber,
      ),
      numberOfApiEndpointsWithSensitiveDataExposed: pulumi.decodeOptional(
        map['numberOfApiEndpointsWithSensitiveDataExposed'],
        pulumi.decodeNumber,
      ),
      numberOfExternalApiEndpoints: pulumi.decodeOptional(
        map['numberOfExternalApiEndpoints'],
        pulumi.decodeNumber,
      ),
      numberOfInactiveApiEndpoints: pulumi.decodeOptional(
        map['numberOfInactiveApiEndpoints'],
        pulumi.decodeNumber,
      ),
      numberOfUnauthenticatedApiEndpoints: pulumi.decodeOptional(
        map['numberOfUnauthenticatedApiEndpoints'],
        pulumi.decodeNumber,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sensitivityLabel: pulumi.decodeOptional(
        map['sensitivityLabel'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
