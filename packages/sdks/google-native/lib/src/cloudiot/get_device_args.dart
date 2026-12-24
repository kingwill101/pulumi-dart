// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudiot_v1_get_device_args_doc}
/// Arguments for getDevice.
/// {@endtemplate}
/// {@macro pulumi_cloudiot_v1_get_device_args_doc}
class const GetDeviceArgs({
  required final pulumi.Input<String> deviceId,
  final pulumi.Input<String?>? fieldMask,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> registryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceId': deviceId,
      'fieldMask': ?fieldMask,
      'location': location,
      'project': ?project,
      'registryId': registryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceId: pulumi.decodeInput(map['deviceId'], pulumi.decodeString),
      fieldMask: pulumi.decodeOptionalInput(
        map['fieldMask'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      registryId: pulumi.decodeInput(map['registryId'], pulumi.decodeString),
    );
  }
}
