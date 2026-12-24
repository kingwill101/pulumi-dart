// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters used in Dataproc JobType executions.
class const DataprocParametersResponse({
  /// URI for cluster used to run Dataproc execution. Format: `projects/{PROJECT_ID}/regions/{REGION}/clusters/{CLUSTER_NAME}`
  required final pulumi.Input<String> cluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cluster': cluster};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
    );
  }
}
