// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_consumption_get_budget_resource_group_get_budget_resource_group_args_doc}
/// Arguments for getBudgetResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_consumption_get_budget_resource_group_get_budget_resource_group_args_doc}
class const GetBudgetResourceGroupArgs({
  /// The name of this Consumption Budget.
  required final pulumi.Input<String> name,

  /// The ID of the subscription.
  required final pulumi.Input<String> resourceGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'resourceGroupId': resourceGroupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupId: pulumi.decodeInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
