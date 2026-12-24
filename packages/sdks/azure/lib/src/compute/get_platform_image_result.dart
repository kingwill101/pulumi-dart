// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPlatformImage.
class const GetPlatformImageResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? offer,
  final String? publisher,
  final String? sku,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'offer': ?offer,
      'publisher': ?publisher,
      'sku': ?sku,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      offer: pulumi.decodeOptional(map['offer'], pulumi.decodeString),
      publisher: pulumi.decodeOptional(map['publisher'], pulumi.decodeString),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
