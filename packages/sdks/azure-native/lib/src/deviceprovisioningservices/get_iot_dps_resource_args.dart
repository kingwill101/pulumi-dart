// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceprovisioningservices_get_iot_dps_resource_args_doc}
/// Arguments for getIotDpsResource.
/// {@endtemplate}
/// {@macro pulumi_deviceprovisioningservices_get_iot_dps_resource_args_doc}
class const GetIotDpsResourceArgs({
  /// Name of the provisioning service to retrieve.
  required final pulumi.Input<String> provisioningServiceName,

  /// Resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningServiceName': provisioningServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningServiceName: pulumi.decodeInput(
        map['provisioningServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
