// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_device.dart';

/// {@template pulumi_sagemaker_device_device_args_doc}
/// The set of arguments for Device.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_device_device_args_doc}
class const DeviceArgs({
  /// The device to register with SageMaker AI Edge Manager. See Device details below.
  required final pulumi.Input<DeviceDevice> device,

  /// The name of the Device Fleet.
  required final pulumi.Input<String> deviceFleetName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'device': pulumi.Input.mapInputValue<DeviceDevice, Map<String, dynamic>>(
        device,
        (value) => value.toMap(),
      ),
      'deviceFleetName': deviceFleetName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      device: pulumi.decodeObjectInput(map['device'], DeviceDevice.fromMap),
      deviceFleetName: pulumi.decodeInput(
        map['deviceFleetName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
