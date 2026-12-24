// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceupdate_get_private_endpoint_connection_proxy_args_doc}
/// Arguments for getPrivateEndpointConnectionProxy.
/// {@endtemplate}
/// {@macro pulumi_deviceupdate_get_private_endpoint_connection_proxy_args_doc}
class const GetPrivateEndpointConnectionProxyArgs({
  /// Account name.
  required final pulumi.Input<String> accountName,

  /// The ID of the private endpoint connection proxy object.
  required final pulumi.Input<String> privateEndpointConnectionProxyId,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'privateEndpointConnectionProxyId': privateEndpointConnectionProxyId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      privateEndpointConnectionProxyId: pulumi.decodeInput(
        map['privateEndpointConnectionProxyId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
