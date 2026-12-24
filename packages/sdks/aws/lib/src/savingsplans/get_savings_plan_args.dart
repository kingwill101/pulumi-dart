// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_savingsplans_get_savings_plan_get_savings_plan_args_doc}
/// Arguments for getSavingsPlan.
/// {@endtemplate}
/// {@macro pulumi_savingsplans_get_savings_plan_get_savings_plan_args_doc}
class const GetSavingsPlanArgs({
  /// The ID of the Savings Plan.
  required final pulumi.Input<String> savingsPlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'savingsPlanId': savingsPlanId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      savingsPlanId: pulumi.decodeInput(
        map['savingsPlanId'],
        pulumi.decodeString,
      ),
    );
  }
}
