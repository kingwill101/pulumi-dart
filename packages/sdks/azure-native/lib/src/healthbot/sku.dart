// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_name.dart';

/// The resource model definition representing SKU
class const Sku({
  /// The name of the Azure Health Bot SKU
  required final pulumi.Input<SkuName> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': pulumi.Input.mapInputValue<SkuName, String>(
        name,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeEnumInput(map['name'], SkuName.fromValue));
  }
}
