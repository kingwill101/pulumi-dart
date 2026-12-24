// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_bucket_cors_rule.dart';

/// Result data returned by getR2BucketCors.
class const GetR2BucketCorsResult({
  /// Cloudflare account ID that owns the R2 resource.
  final String? accountId,

  /// Name of the bucket.
  final String? bucketName,
  final List<GetR2BucketCorsRule>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketName': ?bucketName,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetR2BucketCorsRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeOptional(map['bucketName'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, GetR2BucketCorsRule.fromMap),
      ),
    );
  }
}
