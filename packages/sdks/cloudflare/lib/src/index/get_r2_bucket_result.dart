// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getR2Bucket.
class const GetR2BucketResult({
  /// Cloudflare account ID that owns the R2 resource.
  final String? accountId,

  /// Name of the bucket.
  final String? bucketName,

  /// Creation timestamp.
  final String? creationDate,

  /// Name of the bucket.
  final String? id,

  /// Jurisdiction where objects in this bucket are guaranteed to be stored.
  /// Available values: "default", "eu", "us", "fedramp", "fedramp-high".
  final String? jurisdiction,

  /// Location of the bucket.
  /// Available values: "apac", "eeur", "enam", "weur", "wnam", "oc".
  final String? location,

  /// Name of the bucket.
  final String? name,

  /// Storage class for newly uploaded objects, unless specified otherwise.
  /// Available values: "Standard", "InfrequentAccess".
  final String? storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketName': ?bucketName,
      'creationDate': ?creationDate,
      'id': ?id,
      'jurisdiction': ?jurisdiction,
      'location': ?location,
      'name': ?name,
      'storageClass': ?storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeOptional(map['bucketName'], pulumi.decodeString),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jurisdiction: pulumi.decodeOptional(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      storageClass: pulumi.decodeOptional(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
