// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridcloud_get_cloud_connection_args_doc}
/// Arguments for getCloudConnection.
/// {@endtemplate}
/// {@macro pulumi_hybridcloud_get_cloud_connection_args_doc}
class const GetCloudConnectionArgs({
  /// The name of the cloud connection resource
  required final pulumi.Input<String> cloudConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudConnectionName': cloudConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudConnectionName: pulumi.decodeInput(
        map['cloudConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
