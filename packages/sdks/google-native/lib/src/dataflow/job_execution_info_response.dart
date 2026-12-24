// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information about how a Cloud Dataflow job will be executed that isn't contained in the submitted job.
class const JobExecutionInfoResponse({
  /// A mapping from each stage to the information about that stage.
  required final pulumi.Input<Map<String, String>> stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'stages': stages};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stages: pulumi.decodeInput(
        map['stages'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
