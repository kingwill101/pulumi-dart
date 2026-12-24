// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_consumption_get_budget_args_doc}
/// Arguments for getBudget.
/// {@endtemplate}
/// {@macro pulumi_consumption_get_budget_args_doc}
class const GetBudgetArgs({
  /// Budget Name.
  required final pulumi.Input<String> budgetName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'budgetName': budgetName, 'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      budgetName: pulumi.decodeInput(map['budgetName'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
