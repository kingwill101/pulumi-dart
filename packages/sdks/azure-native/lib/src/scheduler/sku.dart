// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_definition.dart';

class const Sku({
  /// Gets or set the SKU.
  final pulumi.Input<SkuDefinition?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?pulumi.Input.mapOptionalInputValue<SkuDefinition, String>(
        name,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeEnumOptionalInput(
        map['name'],
        SkuDefinition.fromValue,
      ),
    );
  }
}
