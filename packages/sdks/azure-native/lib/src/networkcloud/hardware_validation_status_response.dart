// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HardwareValidationStatusResponse({
  /// The timestamp of the hardware validation execution.
  required final pulumi.Input<String> lastValidationTime,

  /// The outcome of the hardware validation.
  required final pulumi.Input<String> result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastValidationTime': lastValidationTime,
      'result': result,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastValidationTime: pulumi.decodeInput(
        map['lastValidationTime'],
        pulumi.decodeString,
      ),
      result: pulumi.decodeInput(map['result'], pulumi.decodeString),
    );
  }
}
