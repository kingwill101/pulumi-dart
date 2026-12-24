// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProduct.
class const GetProductResult({
  final String? acceptLanguage,

  /// ARN of the product.
  final String? arn,

  /// Time when the product was created.
  final String? createdTime,

  /// Description of the product.
  final String? description,

  /// Vendor of the product.
  final String? distributor,

  /// Whether the product has a default path.
  final bool? hasDefaultPath,
  final String? id,

  /// Name of the product.
  final String? name,

  /// Owner of the product.
  final String? owner,
  final String? region,

  /// Status of the product.
  final String? status,

  /// Field that provides support information about the product.
  final String? supportDescription,

  /// Contact email for product support.
  final String? supportEmail,

  /// Contact URL for product support.
  final String? supportUrl,

  /// Tags applied to the product.
  final Map<String, String>? tags,

  /// Type of product.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'arn': ?arn,
      'createdTime': ?createdTime,
      'description': ?description,
      'distributor': ?distributor,
      'hasDefaultPath': ?hasDefaultPath,
      'id': ?id,
      'name': ?name,
      'owner': ?owner,
      'region': ?region,
      'status': ?status,
      'supportDescription': ?supportDescription,
      'supportEmail': ?supportEmail,
      'supportUrl': ?supportUrl,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptional(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      distributor: pulumi.decodeOptional(
        map['distributor'],
        pulumi.decodeString,
      ),
      hasDefaultPath: pulumi.decodeOptional(
        map['hasDefaultPath'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      supportDescription: pulumi.decodeOptional(
        map['supportDescription'],
        pulumi.decodeString,
      ),
      supportEmail: pulumi.decodeOptional(
        map['supportEmail'],
        pulumi.decodeString,
      ),
      supportUrl: pulumi.decodeOptional(map['supportUrl'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
