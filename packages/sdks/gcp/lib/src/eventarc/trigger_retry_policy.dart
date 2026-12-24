// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerRetryPolicy({
  /// The maximum number of delivery attempts for any message. The only valid
  /// value is 1.
  final pulumi.Input<int?>? maxAttempts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxAttempts': ?maxAttempts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAttempts: pulumi.decodeOptionalInput(
        map['maxAttempts'],
        pulumi.decodeInt,
      ),
    );
  }
}
