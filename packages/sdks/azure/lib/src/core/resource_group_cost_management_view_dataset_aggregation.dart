// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceGroupCostManagementViewDatasetAggregation({
  /// The name of the column to aggregate. Changing this forces a new Cost Management View for a Resource Group to be created.
  required final pulumi.Input<String> columnName,

  /// The name which should be used for this aggregation. Changing this forces a new Cost Management View for a Resource Group to be created.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'columnName': columnName, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
