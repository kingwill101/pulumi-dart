import 'package:pulumi/pulumi.dart' as pulumi;

/// Service Fabric managed cluster Sku definition
class const Sku({
  /// Sku Name.
  required final pulumi.Input<dynamic> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], (value) => value));
  }
}
