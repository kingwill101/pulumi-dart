// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU that defines the tier and kind of the peering.
class const PeeringSkuResponse({
  /// The family of the peering SKU.
  required final pulumi.Input<String> family,

  /// The name of the peering SKU.
  final pulumi.Input<String?>? name,

  /// The size of the peering SKU.
  required final pulumi.Input<String> size,

  /// The tier of the peering SKU.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'family': family,
      'name': ?name,
      'size': size,
      'tier': tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
