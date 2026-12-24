// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayAutoscaleConfiguration({
  /// Maximum capacity for autoscaling. Accepted values are in the range `2` to `125`.
  final pulumi.Input<int?>? maxCapacity,

  /// Minimum capacity for autoscaling. Accepted values are in the range `0` to `100`.
  required final pulumi.Input<int> minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': ?maxCapacity,
      'minCapacity': minCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeInt,
      ),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeInt),
    );
  }
}
