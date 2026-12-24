// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservationDeleteAfterDuration({
  /// Number of nanoseconds for the auto-delete duration.
  final pulumi.Input<int?>? nanos,

  /// Number of seconds for the auto-delete duration.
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
