// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepEksResourceScalingConfigScalingResourceResource({
  /// Name of the Horizontal Pod Autoscaler.
  final pulumi.Input<String?>? hpaName,

  /// Name of the Kubernetes object.
  required final pulumi.Input<String> name,

  /// Kubernetes namespace.
  required final pulumi.Input<String> namespace,

  /// Name of the resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hpaName': ?hpaName,
      'name': name,
      'namespace': namespace,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hpaName: pulumi.decodeOptionalInput(map['hpaName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
