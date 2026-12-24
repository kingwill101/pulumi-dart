// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_private_endpoint.dart';

/// {@template pulumi_deviceupdate_private_endpoint_connection_proxy_args_doc}
/// The set of arguments for PrivateEndpointConnectionProxy.
/// {@endtemplate}
/// {@macro pulumi_deviceupdate_private_endpoint_connection_proxy_args_doc}
class const PrivateEndpointConnectionProxyArgs({
  /// Account name.
  required final pulumi.Input<String> accountName,

  /// The ID of the private endpoint connection proxy object.
  final pulumi.Input<String?>? privateEndpointConnectionProxyId,

  /// Remote private endpoint details.
  final pulumi.Input<RemotePrivateEndpoint?>? remotePrivateEndpoint,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Operation status.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'privateEndpointConnectionProxyId': ?privateEndpointConnectionProxyId,
      'remotePrivateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            RemotePrivateEndpoint,
            Map<String, dynamic>
          >(remotePrivateEndpoint, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      privateEndpointConnectionProxyId: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionProxyId'],
        pulumi.decodeString,
      ),
      remotePrivateEndpoint: pulumi.decodeOptionalObjectInput(
        map['remotePrivateEndpoint'],
        RemotePrivateEndpoint.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
