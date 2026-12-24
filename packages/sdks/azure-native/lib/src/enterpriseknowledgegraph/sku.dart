import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU of the EnterpriseKnowledgeGraph service account.
class const Sku({
  /// The sku name
  required final pulumi.Input<dynamic> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], (value) => value));
  }
}
