// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU of the EnterpriseKnowledgeGraph service account.
class const SkuResponse({
  /// The sku name
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
