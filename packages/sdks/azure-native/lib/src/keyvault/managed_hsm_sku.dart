// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_hsm_sku_name.dart';

/// SKU details
class const ManagedHsmSku({
  /// SKU Family of the managed HSM Pool
  required final pulumi.Input<dynamic> family,

  /// SKU of the managed HSM Pool
  required final pulumi.Input<ManagedHsmSkuName> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'family': family,
      'name': pulumi.Input.mapInputValue<ManagedHsmSkuName, String>(
        name,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeInput(map['family'], (value) => value),
      name: pulumi.decodeEnumInput(map['name'], ManagedHsmSkuName.fromValue),
    );
  }
}
