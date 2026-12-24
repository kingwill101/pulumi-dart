// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationAcceleratorResourceRequestsResponse({
  /// Cpu allocated to each application accelerator component. 1 core can be represented by 1 or 1000m
  required final pulumi.Input<String> cpu,

  /// Instance count of the application accelerator component.
  required final pulumi.Input<int> instanceCount,

  /// Memory allocated to each application accelerator component. 1 GB can be represented by 1Gi or 1024Mi.
  required final pulumi.Input<String> memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'instanceCount': instanceCount,
      'memory': memory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeString),
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
    );
  }
}
