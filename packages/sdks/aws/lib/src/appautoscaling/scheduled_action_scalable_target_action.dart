// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledActionScalableTargetAction({
  /// Maximum capacity. At least one of `maxCapacity` or `minCapacity` must be set.
  final pulumi.Input<int?>? maxCapacity,

  /// Minimum capacity. At least one of `minCapacity` or `maxCapacity` must be set.
  final pulumi.Input<int?>? minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': ?maxCapacity,
      'minCapacity': ?minCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeInt,
      ),
      minCapacity: pulumi.decodeOptionalInput(
        map['minCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
