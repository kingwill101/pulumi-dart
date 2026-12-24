// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spaces_bucket_lifecycle_rule_expiration.dart';
import 'spaces_bucket_lifecycle_rule_noncurrent_version_expiration.dart';

class const SpacesBucketLifecycleRule({
  /// Specifies the number of days after initiating a multipart
  /// upload when the multipart upload must be completed or else Spaces will abort the upload.
  final pulumi.Input<int?>? abortIncompleteMultipartUploadDays,

  /// Specifies lifecycle rule status.
  required final pulumi.Input<bool> enabled,

  /// Specifies a time period after which applicable objects expire (documented below).
  final pulumi.Input<SpacesBucketLifecycleRuleExpiration?>? expiration,

  /// Unique identifier for the rule.
  final pulumi.Input<String?>? id,

  /// Specifies when non-current object versions expire (documented below).
  ///
  /// At least one of `expiration` or `noncurrentVersionExpiration` must be specified.
  final pulumi.Input<SpacesBucketLifecycleRuleNoncurrentVersionExpiration?>?
  noncurrentVersionExpiration,

  /// Object key prefix identifying one or more objects to which the rule applies.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortIncompleteMultipartUploadDays': ?abortIncompleteMultipartUploadDays,
      'enabled': enabled,
      'expiration':
          ?pulumi.Input.mapOptionalInputValue<
            SpacesBucketLifecycleRuleExpiration,
            Map<String, dynamic>
          >(expiration, (value) => value.toMap()),
      'id': ?id,
      'noncurrentVersionExpiration':
          ?pulumi.Input.mapOptionalInputValue<
            SpacesBucketLifecycleRuleNoncurrentVersionExpiration,
            Map<String, dynamic>
          >(noncurrentVersionExpiration, (value) => value.toMap()),
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abortIncompleteMultipartUploadDays: pulumi.decodeOptionalInput(
        map['abortIncompleteMultipartUploadDays'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expiration: pulumi.decodeOptionalObjectInput(
        map['expiration'],
        SpacesBucketLifecycleRuleExpiration.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      noncurrentVersionExpiration: pulumi.decodeOptionalObjectInput(
        map['noncurrentVersionExpiration'],
        SpacesBucketLifecycleRuleNoncurrentVersionExpiration.fromMap,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
