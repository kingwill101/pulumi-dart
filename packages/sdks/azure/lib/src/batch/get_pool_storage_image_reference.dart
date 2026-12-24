// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolStorageImageReference({
  /// The Batch pool ID.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> offer,

  /// The name of the extension handler publisher.The name of the extension handler publisher.
  required final pulumi.Input<String> publisher,
  required final pulumi.Input<String> sku,
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'offer': offer,
      'publisher': publisher,
      'sku': sku,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      offer: pulumi.decodeInput(map['offer'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
