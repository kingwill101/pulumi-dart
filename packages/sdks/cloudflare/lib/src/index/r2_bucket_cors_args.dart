// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_bucket_cors_rule.dart';

/// {@template pulumi_index_r2_bucket_cors_r2_bucket_cors_args_doc}
/// The set of arguments for R2BucketCors.
/// {@endtemplate}
/// {@macro pulumi_index_r2_bucket_cors_r2_bucket_cors_args_doc}
class const R2BucketCorsArgs({
  /// Cloudflare account ID that owns the R2 resource.
  required final pulumi.Input<String> accountId,

  /// Name of the bucket.
  required final pulumi.Input<String> bucketName,

  /// Jurisdiction of the bucket
  final pulumi.Input<String?>? jurisdiction,
  final pulumi.Input<List<R2BucketCorsRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bucketName': bucketName,
      'jurisdiction': ?jurisdiction,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<R2BucketCorsRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<R2BucketCorsRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, R2BucketCorsRule.fromMap),
      ),
    );
  }
}
