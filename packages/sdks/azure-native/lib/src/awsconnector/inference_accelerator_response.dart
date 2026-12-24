// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of InferenceAccelerator
class const InferenceAcceleratorResponse({
  /// The Elastic Inference accelerator device name. The ``deviceName`` must also be referenced in a container definition as a [ResourceRequirement](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ResourceRequirement.html).
  final pulumi.Input<String?>? deviceName,

  /// The Elastic Inference accelerator type to use.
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
