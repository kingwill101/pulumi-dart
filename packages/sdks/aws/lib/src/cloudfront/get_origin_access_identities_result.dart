// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOriginAccessIdentities.
class const GetOriginAccessIdentitiesResult({
  final List<String>? comments,

  /// Set of ARNs of the matched origin access identities.
  final List<String>? iamArns,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of IDs of the matched origin access identities.
  final List<String>? ids,

  /// Set of S3 canonical user IDs of the matched origin access identities.
  final List<String>? s3CanonicalUserIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comments': ?comments,
      'iamArns': ?iamArns,
      'id': ?id,
      'ids': ?ids,
      's3CanonicalUserIds': ?s3CanonicalUserIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comments: pulumi.decodeOptional(
        map['comments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iamArns: pulumi.decodeOptional(
        map['iamArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      s3CanonicalUserIds: pulumi.decodeOptional(
        map['s3CanonicalUserIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
