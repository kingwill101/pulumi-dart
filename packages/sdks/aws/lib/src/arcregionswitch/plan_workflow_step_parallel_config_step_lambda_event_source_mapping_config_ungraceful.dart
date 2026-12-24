// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigUngraceful({
  required final pulumi.Input<String> behavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'behavior': behavior};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeInput(map['behavior'], pulumi.decodeString),
    );
  }
}
