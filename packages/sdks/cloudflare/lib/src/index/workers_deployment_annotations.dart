// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersDeploymentAnnotations({
  /// Human-readable message about the deployment. Truncated to 1000 bytes if longer.
  final pulumi.Input<String?>? workersMessage,

  /// Operation that triggered the creation of the deployment.
  final pulumi.Input<String?>? workersTriggeredBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workersMessage': ?workersMessage,
      'workersTriggeredBy': ?workersTriggeredBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workersMessage: pulumi.decodeOptionalInput(
        map['workersMessage'],
        pulumi.decodeString,
      ),
      workersTriggeredBy: pulumi.decodeOptionalInput(
        map['workersTriggeredBy'],
        pulumi.decodeString,
      ),
    );
  }
}
