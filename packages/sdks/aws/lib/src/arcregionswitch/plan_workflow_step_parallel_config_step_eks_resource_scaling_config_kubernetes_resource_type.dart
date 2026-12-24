// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepEksResourceScalingConfigKubernetesResourceType({
  /// Kubernetes API version.
  required final pulumi.Input<String> apiVersion,

  /// Kubernetes resource kind.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiVersion': apiVersion, 'kind': kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeInput(map['apiVersion'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
