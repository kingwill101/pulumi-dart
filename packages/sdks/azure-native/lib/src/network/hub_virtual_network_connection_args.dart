// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_configuration.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_hub_virtual_network_connection_args_doc}
/// The set of arguments for HubVirtualNetworkConnection.
/// {@endtemplate}
/// {@macro pulumi_network_hub_virtual_network_connection_args_doc}
class const HubVirtualNetworkConnectionArgs({
  /// Deprecated: VirtualHub to RemoteVnet transit to enabled or not.
  final pulumi.Input<bool?>? allowHubToRemoteVnetTransit,

  /// Deprecated: Allow RemoteVnet to use Virtual Hub's gateways.
  final pulumi.Input<bool?>? allowRemoteVnetToUseHubVnetGateways,

  /// The name of the HubVirtualNetworkConnection.
  final pulumi.Input<String?>? connectionName,

  /// Enable internet security.
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Reference to the remote virtual network.
  final pulumi.Input<SubResource?>? remoteVirtualNetwork,

  /// The resource group name of the HubVirtualNetworkConnection.
  required final pulumi.Input<String> resourceGroupName,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final pulumi.Input<RoutingConfiguration?>? routingConfiguration,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowHubToRemoteVnetTransit': ?allowHubToRemoteVnetTransit,
      'allowRemoteVnetToUseHubVnetGateways':
          ?allowRemoteVnetToUseHubVnetGateways,
      'connectionName': ?connectionName,
      'enableInternetSecurity': ?enableInternetSecurity,
      'id': ?id,
      'name': ?name,
      'remoteVirtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(remoteVirtualNetwork, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'routingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingConfiguration,
            Map<String, dynamic>
          >(routingConfiguration, (value) => value.toMap()),
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowHubToRemoteVnetTransit: pulumi.decodeOptionalInput(
        map['allowHubToRemoteVnetTransit'],
        pulumi.decodeBool,
      ),
      allowRemoteVnetToUseHubVnetGateways: pulumi.decodeOptionalInput(
        map['allowRemoteVnetToUseHubVnetGateways'],
        pulumi.decodeBool,
      ),
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      enableInternetSecurity: pulumi.decodeOptionalInput(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      remoteVirtualNetwork: pulumi.decodeOptionalObjectInput(
        map['remoteVirtualNetwork'],
        SubResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingConfiguration: pulumi.decodeOptionalObjectInput(
        map['routingConfiguration'],
        RoutingConfiguration.fromMap,
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
