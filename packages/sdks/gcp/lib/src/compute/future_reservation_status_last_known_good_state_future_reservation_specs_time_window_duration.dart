// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FutureReservationStatusLastKnownGoodStateFutureReservationSpecsTimeWindowDuration({
  /// Span of time that's a fraction of a second at nanosecond resolution.
  final pulumi.Input<int?>? nanos,

  /// Span of time at a resolution of a second. Must be from 0 to 315,576,000,000 inclusive.
  final pulumi.Input<String?>? seconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nanos': ?nanos, 'seconds': ?seconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nanos: pulumi.decodeOptionalInput(map['nanos'], pulumi.decodeInt),
      seconds: pulumi.decodeOptionalInput(map['seconds'], pulumi.decodeString),
    );
  }
}
