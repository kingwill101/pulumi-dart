// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getGlobalReachConnection.
class const GetGlobalReachConnectionResult({
  /// The network used for global reach carved out from the original network block
  /// provided for the private cloud
  final String? addressPrefix,

  /// Authorization key from the peer express route used for the global reach
  /// connection
  final String? authorizationKey,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The connection status of the global reach connection
  final String? circuitConnectionStatus,

  /// The ID of the Private Cloud's ExpressRoute Circuit that is participating in the
  /// global reach connection
  final String? expressRouteId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Identifier of the ExpressRoute Circuit to peer with in the global reach
  /// connection
  final String? peerExpressRouteCircuit,

  /// The state of the  ExpressRoute Circuit Authorization provisioning
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'authorizationKey': ?authorizationKey,
      'azureApiVersion': ?azureApiVersion,
      'circuitConnectionStatus': ?circuitConnectionStatus,
      'expressRouteId': ?expressRouteId,
      'id': ?id,
      'name': ?name,
      'peerExpressRouteCircuit': ?peerExpressRouteCircuit,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptional(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      authorizationKey: pulumi.decodeOptional(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      circuitConnectionStatus: pulumi.decodeOptional(
        map['circuitConnectionStatus'],
        pulumi.decodeString,
      ),
      expressRouteId: pulumi.decodeOptional(
        map['expressRouteId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerExpressRouteCircuit: pulumi.decodeOptional(
        map['peerExpressRouteCircuit'],
        pulumi.decodeString,
      ),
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
