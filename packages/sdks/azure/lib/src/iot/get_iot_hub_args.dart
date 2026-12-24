// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_get_iot_hub_get_iot_hub_args_doc}
/// Arguments for getIotHub.
/// {@endtemplate}
/// {@macro pulumi_iot_get_iot_hub_get_iot_hub_args_doc}
class const GetIotHubArgs({
  /// The name of this IoTHub.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the IoTHub exists.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the IoTHub.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
