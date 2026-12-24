// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetes_list_connected_cluster_user_credentials_args_doc}
/// Arguments for listConnectedClusterUserCredentials.
/// {@endtemplate}
/// {@macro pulumi_kubernetes_list_connected_cluster_user_credentials_args_doc}
class const ListConnectedClusterUserCredentialsArgs({
  /// The mode of client authentication.
  required final pulumi.Input<dynamic> authenticationMethod,

  /// Boolean value to indicate whether the request is for client side proxy or not
  required final pulumi.Input<bool> clientProxy,

  /// The name of the Kubernetes cluster on which get is called.
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMethod': authenticationMethod,
      'clientProxy': clientProxy,
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMethod: pulumi.decodeInput(
        map['authenticationMethod'],
        (value) => value,
      ),
      clientProxy: pulumi.decodeInput(map['clientProxy'], pulumi.decodeBool),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
