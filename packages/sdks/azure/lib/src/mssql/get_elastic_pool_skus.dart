// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetElasticPoolSkus({
  /// The scale up/out capacity, representing server's compute units.
  required final pulumi.Input<int> capacity,

  /// The `family` of hardware.
  required final pulumi.Input<String> family,

  /// The name of the elastic pool.
  required final pulumi.Input<String> name,

  /// The tier of the particular SKU.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': capacity,
      'family': family,
      'name': name,
      'tier': tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
