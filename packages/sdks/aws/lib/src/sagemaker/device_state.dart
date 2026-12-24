// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_device.dart';

/// Input properties used for looking up and filtering Device resources.
class const DeviceState({
  final pulumi.Input<String?>? agentVersion,

  /// ARN assigned by AWS to this Device.
  final pulumi.Input<String?>? arn,

  /// The device to register with SageMaker AI Edge Manager. See Device details below.
  final pulumi.Input<DeviceDevice?>? device,

  /// The name of the Device Fleet.
  final pulumi.Input<String?>? deviceFleetName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': ?agentVersion,
      'arn': ?arn,
      'device':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceDevice,
            Map<String, dynamic>
          >(device, (value) => value.toMap()),
      'deviceFleetName': ?deviceFleetName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      device: pulumi.decodeOptionalObjectInput(
        map['device'],
        DeviceDevice.fromMap,
      ),
      deviceFleetName: pulumi.decodeOptionalInput(
        map['deviceFleetName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
