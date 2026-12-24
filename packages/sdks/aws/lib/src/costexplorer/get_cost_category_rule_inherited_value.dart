// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCostCategoryRuleInheritedValue({
  /// Key to extract cost category values.
  required final pulumi.Input<String> dimensionKey,

  /// Name of the dimension that's used to group costs. If you specify `LINKED_ACCOUNT_NAME`, the cost category value is based on account name. If you specify `TAG`, the cost category value will be based on the value of the specified tag key. Valid values are `LINKED_ACCOUNT_NAME`, `TAG`
  required final pulumi.Input<String> dimensionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensionKey': dimensionKey,
      'dimensionName': dimensionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensionKey: pulumi.decodeInput(
        map['dimensionKey'],
        pulumi.decodeString,
      ),
      dimensionName: pulumi.decodeInput(
        map['dimensionName'],
        pulumi.decodeString,
      ),
    );
  }
}
