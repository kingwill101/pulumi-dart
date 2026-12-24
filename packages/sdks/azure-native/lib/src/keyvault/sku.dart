// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_name.dart';

/// SKU details
class const Sku({
  /// SKU family name
  required final pulumi.Input<dynamic> family,

  /// SKU name to specify whether the key vault is a standard vault or a premium vault.
  required final pulumi.Input<SkuName> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'family': family,
      'name': pulumi.Input.mapInputValue<SkuName, String>(
        name,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeInput(map['family'], (value) => value),
      name: pulumi.decodeEnumInput(map['name'], SkuName.fromValue),
    );
  }
}
