// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getAuthorization.
class const GetAuthorizationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ID of the ExpressRoute Circuit Authorization
  final String? expressRouteAuthorizationId,

  /// The key of the ExpressRoute Circuit Authorization
  final String? expressRouteAuthorizationKey,

  /// The ID of the ExpressRoute Circuit
  final String? expressRouteId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The state of the ExpressRoute Circuit Authorization provisioning
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'expressRouteAuthorizationId': ?expressRouteAuthorizationId,
      'expressRouteAuthorizationKey': ?expressRouteAuthorizationKey,
      'expressRouteId': ?expressRouteId,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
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
      expressRouteAuthorizationId: pulumi.decodeOptional(
        map['expressRouteAuthorizationId'],
        pulumi.decodeString,
      ),
      expressRouteAuthorizationKey: pulumi.decodeOptional(
        map['expressRouteAuthorizationKey'],
        pulumi.decodeString,
      ),
      expressRouteId: pulumi.decodeOptional(
        map['expressRouteId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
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
