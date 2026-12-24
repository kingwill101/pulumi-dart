// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetStorageProfileImageReference({
  /// Specifies the ID of the (custom) image to use to create the virtual machine scale set, as in the example below.
  final pulumi.Input<String?>? id,

  /// Specifies the offer of the image used to create the virtual machines.
  final pulumi.Input<String?>? offer,

  /// Specifies the publisher of the image used to create the virtual machines.
  final pulumi.Input<String?>? publisher,

  /// Specifies the SKU of the image used to create the virtual machines.
  final pulumi.Input<String?>? sku,

  /// Specifies the version of the image used to create the virtual machines.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'offer': ?offer,
      'publisher': ?publisher,
      'sku': ?sku,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      offer: pulumi.decodeOptionalInput(map['offer'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
