// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationDeleteAfterDuration({
  /// Number of nanoseconds for the auto-delete duration.
  required final pulumi.Input<int> nanos,

  /// Number of seconds for the auto-delete duration.
  required final pulumi.Input<String> seconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nanos': nanos, 'seconds': seconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nanos: pulumi.decodeInput(map['nanos'], pulumi.decodeInt),
      seconds: pulumi.decodeInput(map['seconds'], pulumi.decodeString),
    );
  }
}
