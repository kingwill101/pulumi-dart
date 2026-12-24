// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConfigurationDataCaptureConfigCaptureOption({
  /// Data to be captured. Should be one of `Input`, `Output` or `InputAndOutput`.
  required final pulumi.Input<String> captureMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'captureMode': captureMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      captureMode: pulumi.decodeInput(map['captureMode'], pulumi.decodeString),
    );
  }
}
