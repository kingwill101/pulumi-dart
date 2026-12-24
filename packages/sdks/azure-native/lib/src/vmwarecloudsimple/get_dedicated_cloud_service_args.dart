// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwarecloudsimple_get_dedicated_cloud_service_args_doc}
/// Arguments for getDedicatedCloudService.
/// {@endtemplate}
/// {@macro pulumi_vmwarecloudsimple_get_dedicated_cloud_service_args_doc}
class const GetDedicatedCloudServiceArgs({
  /// dedicated cloud Service name
  required final pulumi.Input<String> dedicatedCloudServiceName,

  /// The name of the resource group
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedCloudServiceName': dedicatedCloudServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedCloudServiceName: pulumi.decodeInput(
        map['dedicatedCloudServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
