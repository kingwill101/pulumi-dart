// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_get_dps_get_dps_args_doc}
/// Arguments for getDps.
/// {@endtemplate}
/// {@macro pulumi_iot_get_dps_get_dps_args_doc}
class const GetDpsArgs({
  /// Specifies the name of the Iot Device Provisioning Service resource.
  required final pulumi.Input<String> name,

  /// The name of the resource group under which the Iot Device Provisioning Service is located in.
  required final pulumi.Input<String> resourceGroupName,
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
