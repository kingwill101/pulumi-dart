// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku of this Bastion Host.
class SkuResponse {
  /// The name of the sku of this Bastion Host.
  final pulumi.Input<String?>? name;

  /// Creates a new [SkuResponse].
  /// [name] The name of the sku of this Bastion Host.
  new({pulumi.Input<String?>? name})
    : name = name ?? pulumi.Input.fromValue('Standard');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
