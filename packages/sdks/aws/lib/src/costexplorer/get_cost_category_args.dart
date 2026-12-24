// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costexplorer_get_cost_category_get_cost_category_args_doc}
/// Arguments for getCostCategory.
/// {@endtemplate}
/// {@macro pulumi_costexplorer_get_cost_category_get_cost_category_args_doc}
class const GetCostCategoryArgs({
  /// Unique name for the Cost Category.
  required final pulumi.Input<String> costCategoryArn,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'costCategoryArn': costCategoryArn, 'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategoryArn: pulumi.decodeInput(
        map['costCategoryArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
