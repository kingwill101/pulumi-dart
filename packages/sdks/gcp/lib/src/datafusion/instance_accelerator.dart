// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceAccelerator({
  /// The type of an accelator for a CDF instance.
  /// Possible values are: `CDC`, `HEALTHCARE`, `CCAI_INSIGHTS`.
  required final pulumi.Input<String> acceleratorType,

  /// The type of an accelator for a CDF instance.
  /// Possible values are: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorType': acceleratorType,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
