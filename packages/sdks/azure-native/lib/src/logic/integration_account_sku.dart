import 'package:pulumi/pulumi.dart' as pulumi;

/// The integration account sku.
class const IntegrationAccountSku({
  /// The sku name.
  required final pulumi.Input<dynamic> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], (value) => value));
  }
}
