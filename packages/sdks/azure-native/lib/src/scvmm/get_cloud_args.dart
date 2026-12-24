// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_scvmm_get_cloud_args_doc}
/// Arguments for getCloud.
/// {@endtemplate}
/// {@macro pulumi_scvmm_get_cloud_args_doc}
class const GetCloudArgs({
  /// Name of the Cloud.
  required final pulumi.Input<String> cloudName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudName': cloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudName: pulumi.decodeInput(map['cloudName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
