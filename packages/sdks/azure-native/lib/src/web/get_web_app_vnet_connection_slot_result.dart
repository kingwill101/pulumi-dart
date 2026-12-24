// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'vnet_route_response.dart';

/// Result data returned by getWebAppVnetConnectionSlot.
class const GetWebAppVnetConnectionSlotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A certificate file (.cer) blob containing the public key of the private key used to authenticate a \nPoint-To-Site VPN connection.
  final String? certBlob,

  /// The client certificate thumbprint.
  final String? certThumbprint,

  /// DNS servers to be used by this Virtual Network. This should be a comma-separated list of IP addresses.
  final String? dnsServers,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Flag that is used to denote if this is VNET injection
  final bool? isSwift,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// &lt;code&gt;true&lt;/code&gt; if a resync is required; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? resyncRequired,

  /// The routes that this Virtual Network connection uses.
  final List<VnetRouteResponse>? routes,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The Virtual Network's resource ID.
  final String? vnetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'certBlob': ?certBlob,
      'certThumbprint': ?certThumbprint,
      'dnsServers': ?dnsServers,
      'id': ?id,
      'isSwift': ?isSwift,
      'kind': ?kind,
      'name': ?name,
      'resyncRequired': ?resyncRequired,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VnetRouteResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'vnetResourceId': ?vnetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      certBlob: pulumi.decodeOptional(map['certBlob'], pulumi.decodeString),
      certThumbprint: pulumi.decodeOptional(
        map['certThumbprint'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeOptional(map['dnsServers'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isSwift: pulumi.decodeOptional(map['isSwift'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resyncRequired: pulumi.decodeOptional(
        map['resyncRequired'],
        pulumi.decodeBool,
      ),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, VnetRouteResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vnetResourceId: pulumi.decodeOptional(
        map['vnetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
