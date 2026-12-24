// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFunction.
class const GetFunctionResult({
  /// ARN identifying your CloudFront Function.
  final String? arn,

  /// Source code of the function
  final String? code,

  /// Comment.
  final String? comment,

  /// ETag hash of the function
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of `aws.cloudfront.KeyValueStore` ARNs associated to the function.
  final List<String>? keyValueStoreAssociations,

  /// When this resource was last modified.
  final String? lastModifiedTime,
  final String? name,

  /// Identifier of the function's runtime.
  final String? runtime,
  final String? stage,

  /// Status of the function. Can be `UNPUBLISHED`, `UNASSOCIATED` or `ASSOCIATED`.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'code': ?code,
      'comment': ?comment,
      'etag': ?etag,
      'id': ?id,
      'keyValueStoreAssociations': ?keyValueStoreAssociations,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'runtime': ?runtime,
      'stage': ?stage,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      code: pulumi.decodeOptional(map['code'], pulumi.decodeString),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyValueStoreAssociations: pulumi.decodeOptional(
        map['keyValueStoreAssociations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      runtime: pulumi.decodeOptional(map['runtime'], pulumi.decodeString),
      stage: pulumi.decodeOptional(map['stage'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
