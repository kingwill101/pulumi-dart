// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagesync_get_server_endpoint_args_doc}
/// Arguments for getServerEndpoint.
/// {@endtemplate}
/// {@macro pulumi_storagesync_get_server_endpoint_args_doc}
class const GetServerEndpointArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Server Endpoint object.
  required final pulumi.Input<String> serverEndpointName,

  /// Name of Storage Sync Service resource.
  required final pulumi.Input<String> storageSyncServiceName,

  /// Name of Sync Group resource.
  required final pulumi.Input<String> syncGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serverEndpointName': serverEndpointName,
      'storageSyncServiceName': storageSyncServiceName,
      'syncGroupName': syncGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverEndpointName: pulumi.decodeInput(
        map['serverEndpointName'],
        pulumi.decodeString,
      ),
      storageSyncServiceName: pulumi.decodeInput(
        map['storageSyncServiceName'],
        pulumi.decodeString,
      ),
      syncGroupName: pulumi.decodeInput(
        map['syncGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
