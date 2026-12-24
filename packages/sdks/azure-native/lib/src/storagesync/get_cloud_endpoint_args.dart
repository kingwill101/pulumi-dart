// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagesync_get_cloud_endpoint_args_doc}
/// Arguments for getCloudEndpoint.
/// {@endtemplate}
/// {@macro pulumi_storagesync_get_cloud_endpoint_args_doc}
class const GetCloudEndpointArgs({
  /// Name of Cloud Endpoint object.
  required final pulumi.Input<String> cloudEndpointName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Storage Sync Service resource.
  required final pulumi.Input<String> storageSyncServiceName,

  /// Name of Sync Group resource.
  required final pulumi.Input<String> syncGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudEndpointName': cloudEndpointName,
      'resourceGroupName': resourceGroupName,
      'storageSyncServiceName': storageSyncServiceName,
      'syncGroupName': syncGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudEndpointName: pulumi.decodeInput(
        map['cloudEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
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
