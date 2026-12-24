// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobExecutionProperty({
  /// Maximum number of concurrent runs allowed for a job. The default is 1.
  final pulumi.Input<int?>? maxConcurrentRuns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxConcurrentRuns': ?maxConcurrentRuns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConcurrentRuns: pulumi.decodeOptionalInput(
        map['maxConcurrentRuns'],
        pulumi.decodeInt,
      ),
    );
  }
}
