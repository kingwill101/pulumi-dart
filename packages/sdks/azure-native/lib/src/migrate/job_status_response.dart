// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the job status.
class const JobStatusResponse({
  /// Defines the job name.
  required final pulumi.Input<String> jobName,

  /// Gets or sets the monitoring job percentage.
  required final pulumi.Input<String> jobProgress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jobName': jobName, 'jobProgress': jobProgress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      jobProgress: pulumi.decodeInput(map['jobProgress'], pulumi.decodeString),
    );
  }
}
