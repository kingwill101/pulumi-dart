// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersEcsTaskParametersOverridesInferenceAcceleratorOverride({
  /// Elastic Inference accelerator device name to override for the task. This parameter must match a deviceName specified in the task definition.
  final pulumi.Input<String?>? deviceName,

  /// Elastic Inference accelerator type to use.
  final pulumi.Input<String?>? deviceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': ?deviceName,
      'deviceType': ?deviceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      deviceType: pulumi.decodeOptionalInput(
        map['deviceType'],
        pulumi.decodeString,
      ),
    );
  }
}
