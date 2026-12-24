// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets the time for a one time patch deployment. Timestamp is in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
class const OneTimeScheduleResponseOsconfigV1beta({
  /// The desired patch job execution time.
  required final pulumi.Input<String> executeTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'executeTime': executeTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executeTime: pulumi.decodeInput(map['executeTime'], pulumi.decodeString),
    );
  }
}
