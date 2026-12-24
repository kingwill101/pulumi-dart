// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU details
class const ManagedHsmSkuResponse({
  /// SKU Family of the managed HSM Pool
  required final pulumi.Input<String> family,

  /// SKU of the managed HSM Pool
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'family': family, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
