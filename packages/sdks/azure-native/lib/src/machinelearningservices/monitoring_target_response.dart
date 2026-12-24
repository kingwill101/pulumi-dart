// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Monitoring target definition.
class const MonitoringTargetResponse({
  /// Reference to the deployment asset targeted by this monitor.
  final pulumi.Input<String?>? deploymentId,

  /// Reference to the model asset targeted by this monitor.
  final pulumi.Input<String?>? modelId,

  /// [Required] The machine learning task type of the monitored model.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': ?deploymentId,
      'modelId': ?modelId,
      'taskType': taskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      modelId: pulumi.decodeOptionalInput(map['modelId'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
