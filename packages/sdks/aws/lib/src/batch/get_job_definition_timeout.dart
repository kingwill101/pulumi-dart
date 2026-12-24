// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionTimeout({
  /// Job timeout time (in seconds) that's measured from the job attempt's startedAt timestamp.
  required final pulumi.Input<int> attemptDurationSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attemptDurationSeconds': attemptDurationSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attemptDurationSeconds: pulumi.decodeInput(
        map['attemptDurationSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
