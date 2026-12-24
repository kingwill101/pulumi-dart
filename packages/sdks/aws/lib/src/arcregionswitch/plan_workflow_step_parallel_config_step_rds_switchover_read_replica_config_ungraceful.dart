// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepRdsSwitchoverReadReplicaConfigUngraceful({
  required final pulumi.Input<String> ungraceful,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ungraceful': ungraceful};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ungraceful: pulumi.decodeInput(map['ungraceful'], pulumi.decodeString),
    );
  }
}
