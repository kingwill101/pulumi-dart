// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU of a public IP prefix.
class const PublicIPPrefixSku({
  /// Name of a public IP prefix SKU.
  final pulumi.Input<dynamic>? name,

  /// Tier of a public IP prefix SKU.
  final pulumi.Input<dynamic>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], (value) => value),
      tier: pulumi.decodeOptionalInput(map['tier'], (value) => value),
    );
  }
}
