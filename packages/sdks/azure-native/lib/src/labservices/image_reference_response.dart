// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image reference information. Used in the virtual machine profile.
class const ImageReferenceResponse({
  /// The actual version of the image after use.
  required final pulumi.Input<String> exactVersion,

  /// Image resource ID
  final pulumi.Input<String?>? id,

  /// The image offer if applicable.
  final pulumi.Input<String?>? offer,

  /// The image publisher
  final pulumi.Input<String?>? publisher,

  /// The image SKU
  final pulumi.Input<String?>? sku,

  /// The image version specified on creation.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactVersion': exactVersion,
      'id': ?id,
      'offer': ?offer,
      'publisher': ?publisher,
      'sku': ?sku,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactVersion: pulumi.decodeInput(
        map['exactVersion'],
        pulumi.decodeString,
      ),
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
