// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceprovisioningservices_list_iot_dps_resource_keys_args_doc}
/// Arguments for listIotDpsResourceKeys.
/// {@endtemplate}
/// {@macro pulumi_deviceprovisioningservices_list_iot_dps_resource_keys_args_doc}
class const ListIotDpsResourceKeysArgs({
  /// The provisioning service name to get the shared access keys for.
  required final pulumi.Input<String> provisioningServiceName,

  /// resource group name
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
