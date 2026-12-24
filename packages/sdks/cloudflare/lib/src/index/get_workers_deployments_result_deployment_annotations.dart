// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersDeploymentsResultDeploymentAnnotations({
  /// Human-readable message about the deployment. Truncated to 1000 bytes if longer.
  required final pulumi.Input<String> workersMessage,

  /// Operation that triggered the creation of the deployment.
  required final pulumi.Input<String> workersTriggeredBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workersMessage': workersMessage,
      'workersTriggeredBy': workersTriggeredBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workersMessage: pulumi.decodeInput(
        map['workersMessage'],
        pulumi.decodeString,
      ),
      workersTriggeredBy: pulumi.decodeInput(
        map['workersTriggeredBy'],
        pulumi.decodeString,
      ),
    );
  }
}
