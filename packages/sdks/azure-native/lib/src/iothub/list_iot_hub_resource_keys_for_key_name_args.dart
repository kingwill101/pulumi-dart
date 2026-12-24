// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iothub_list_iot_hub_resource_keys_for_key_name_args_doc}
/// Arguments for listIotHubResourceKeysForKeyName.
/// {@endtemplate}
/// {@macro pulumi_iothub_list_iot_hub_resource_keys_for_key_name_args_doc}
class const ListIotHubResourceKeysForKeyNameArgs({
  /// The name of the shared access policy.
  required final pulumi.Input<String> keyName,

  /// The name of the resource group that contains the IoT hub.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the IoT hub.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
