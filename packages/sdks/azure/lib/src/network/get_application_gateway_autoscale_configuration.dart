// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayAutoscaleConfiguration({
  /// Maximum capacity for autoscaling.
  required final pulumi.Input<int> maxCapacity,

  /// Minimum capacity for autoscaling.
  required final pulumi.Input<int> minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': maxCapacity,
      'minCapacity': minCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeInput(map['maxCapacity'], pulumi.decodeInt),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeInt),
    );
  }
}
