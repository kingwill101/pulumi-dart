// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku for ARM resource
class const Sku({
  /// Sku name
  required final pulumi.Input<String> name,

  /// Sku tier
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
