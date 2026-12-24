// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details for the Managed Services offer’s plan in Azure Marketplace.
class const PlanResponse({
  /// Azure Marketplace plan name.
  required final pulumi.Input<String> name,

  /// Azure Marketplace product code.
  required final pulumi.Input<String> product,

  /// Azure Marketplace publisher ID.
  required final pulumi.Input<String> publisher,

  /// Azure Marketplace plan's version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'product': product,
      'publisher': publisher,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
