// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobDefinitionTimeout({
  /// Time duration in seconds after which AWS Batch terminates your jobs if they have not finished. The minimum value for the timeout is `60` seconds.
  final pulumi.Input<int?>? attemptDurationSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attemptDurationSeconds': ?attemptDurationSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attemptDurationSeconds: pulumi.decodeOptionalInput(
        map['attemptDurationSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
