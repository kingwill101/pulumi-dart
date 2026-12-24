// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_configuration_hub_virtual_network_connection_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getHubVirtualNetworkConnection.
class const GetHubVirtualNetworkConnectionResult({
  /// Deprecated: VirtualHub to RemoteVnet transit to enabled or not.
  final bool? allowHubToRemoteVnetTransit,

  /// Deprecated: Allow RemoteVnet to use Virtual Hub's gateways.
  final bool? allowRemoteVnetToUseHubVnetGateways,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Enable internet security.
  final bool? enableInternetSecurity,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The provisioning state of the hub virtual network connection resource.
  final String? provisioningState,

  /// Reference to the remote virtual network.
  final SubResourceResponse? remoteVirtualNetwork,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final RoutingConfigurationHubVirtualNetworkConnectionResponse?
  routingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowHubToRemoteVnetTransit': ?allowHubToRemoteVnetTransit,
      'allowRemoteVnetToUseHubVnetGateways':
          ?allowRemoteVnetToUseHubVnetGateways,
      'azureApiVersion': ?azureApiVersion,
      'enableInternetSecurity': ?enableInternetSecurity,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'remoteVirtualNetwork': ?remoteVirtualNetwork?.toMap(),
      'routingConfiguration': ?routingConfiguration?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowHubToRemoteVnetTransit: pulumi.decodeOptional(
        map['allowHubToRemoteVnetTransit'],
        pulumi.decodeBool,
      ),
      allowRemoteVnetToUseHubVnetGateways: pulumi.decodeOptional(
        map['allowRemoteVnetToUseHubVnetGateways'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      enableInternetSecurity: pulumi.decodeOptional(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteVirtualNetwork: pulumi.decodeNullableObject(
        map['remoteVirtualNetwork'],
        SubResourceResponse.fromMap,
      ),
      routingConfiguration: pulumi.decodeNullableObject(
        map['routingConfiguration'],
        RoutingConfigurationHubVirtualNetworkConnectionResponse.fromMap,
      ),
    );
  }
}
