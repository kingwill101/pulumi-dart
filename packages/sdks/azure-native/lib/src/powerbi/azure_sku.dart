// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureSku({
  /// SKU name
  required final pulumi.Input<dynamic> name,

  /// SKU tier
  required final pulumi.Input<dynamic> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'tier': tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], (value) => value),
      tier: pulumi.decodeInput(map['tier'], (value) => value),
    );
  }
}
