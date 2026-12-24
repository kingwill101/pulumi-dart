// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azureresiliencemanagement_get_recovery_plan_args_doc}
/// Arguments for getRecoveryPlan.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_get_recovery_plan_args_doc}
class const GetRecoveryPlanArgs({
  /// The name of the recovery orchestration plan.
  required final pulumi.Input<String> recoveryPlanName,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recoveryPlanName': recoveryPlanName,
      'serviceGroupName': serviceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recoveryPlanName: pulumi.decodeInput(
        map['recoveryPlanName'],
        pulumi.decodeString,
      ),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
