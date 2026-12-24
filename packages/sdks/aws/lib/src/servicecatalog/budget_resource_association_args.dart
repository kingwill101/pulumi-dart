// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicecatalog_budget_resource_association_budget_resource_association_args_doc}
/// The set of arguments for BudgetResourceAssociation.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_budget_resource_association_budget_resource_association_args_doc}
class const BudgetResourceAssociationArgs({
  /// Budget name.
  required final pulumi.Input<String> budgetName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource identifier.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'budgetName': budgetName,
      'region': ?region,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      budgetName: pulumi.decodeInput(map['budgetName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
