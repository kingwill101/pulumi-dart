// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterWorkloadAutoscalerProfile({
  /// Specifies whether KEDA Autoscaler can be used for workloads.
  final pulumi.Input<bool?>? kedaEnabled,

  /// Specifies whether Vertical Pod Autoscaler should be enabled.
  final pulumi.Input<bool?>? verticalPodAutoscalerEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kedaEnabled': ?kedaEnabled,
      'verticalPodAutoscalerEnabled': ?verticalPodAutoscalerEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kedaEnabled: pulumi.decodeOptionalInput(
        map['kedaEnabled'],
        pulumi.decodeBool,
      ),
      verticalPodAutoscalerEnabled: pulumi.decodeOptionalInput(
        map['verticalPodAutoscalerEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
