// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceprovisioningservices_list_iot_dps_resource_keys_for_key_name_args_doc}
/// Arguments for listIotDpsResourceKeysForKeyName.
/// {@endtemplate}
/// {@macro pulumi_deviceprovisioningservices_list_iot_dps_resource_keys_for_key_name_args_doc}
class const ListIotDpsResourceKeysForKeyNameArgs({
  /// Logical key name to get key-values for.
  required final pulumi.Input<String> keyName,

  /// Name of the provisioning service.
  required final pulumi.Input<String> provisioningServiceName,

  /// The name of the resource group that contains the provisioning service.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'provisioningServiceName': provisioningServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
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
