// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_canary_evaluation_args_doc}
/// Arguments for getCanaryEvaluation.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_canary_evaluation_args_doc}
class const GetCanaryEvaluationArgs({
  required final pulumi.Input<String> canaryevaluationId,
  required final pulumi.Input<String> instanceId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canaryevaluationId': canaryevaluationId,
      'instanceId': instanceId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canaryevaluationId: pulumi.decodeInput(
        map['canaryevaluationId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
