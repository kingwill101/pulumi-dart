// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleActionFindingFieldsUpdateRelatedFinding({
  /// The product-generated identifier for a related finding.
  required final pulumi.Input<String> id,

  /// The ARN of the product that generated a related finding.
  required final pulumi.Input<String> productArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'productArn': productArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      productArn: pulumi.decodeInput(map['productArn'], pulumi.decodeString),
    );
  }
}
