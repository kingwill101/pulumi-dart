// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_v2_lifecycle_rule_expiration.dart';
import 'bucket_v2_lifecycle_rule_noncurrent_version_expiration.dart';
import 'bucket_v2_lifecycle_rule_noncurrent_version_transition.dart';
import 'bucket_v2_lifecycle_rule_transition.dart';

class const BucketV2LifecycleRule({
  /// Number of days after initiating a multipart upload when the multipart upload must be completed.
  final pulumi.Input<int?>? abortIncompleteMultipartUploadDays,

  /// Lifecycle rule status.
  required final pulumi.Input<bool> enabled,

  /// Configuration of the object expiration. See `expiration` Block below for details.
  final pulumi.Input<List<BucketV2LifecycleRuleExpiration>?>? expirations,

  /// Unique identifier for the rule. Must be less than or equal to 255 characters in length.
  final pulumi.Input<String?>? id,

  /// When noncurrent object versions expire. See `noncurrentVersionExpiration` Block below for details.
  final pulumi.Input<List<BucketV2LifecycleRuleNoncurrentVersionExpiration>?>?
  noncurrentVersionExpirations,

  /// When noncurrent object versions transition. See `noncurrentVersionTransition` Block below for details.
  final pulumi.Input<List<BucketV2LifecycleRuleNoncurrentVersionTransition>?>?
  noncurrentVersionTransitions,

  /// Object key prefix identifying one or more objects to which the rule applies.
  final pulumi.Input<String?>? prefix,

  /// Object tags key and value.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration of the object transition. See `transition` Block below for details.
  final pulumi.Input<List<BucketV2LifecycleRuleTransition>?>? transitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortIncompleteMultipartUploadDays': ?abortIncompleteMultipartUploadDays,
      'enabled': enabled,
      'expirations':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2LifecycleRuleExpiration>,
            List<Map<String, dynamic>>
          >(
            expirations,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2LifecycleRuleExpiration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'noncurrentVersionExpirations':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2LifecycleRuleNoncurrentVersionExpiration>,
            List<Map<String, dynamic>>
          >(
            noncurrentVersionExpirations,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2LifecycleRuleNoncurrentVersionExpiration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noncurrentVersionTransitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2LifecycleRuleNoncurrentVersionTransition>,
            List<Map<String, dynamic>>
          >(
            noncurrentVersionTransitions,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2LifecycleRuleNoncurrentVersionTransition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefix': ?prefix,
      'tags': ?tags,
      'transitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2LifecycleRuleTransition>,
            List<Map<String, dynamic>>
          >(
            transitions,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2LifecycleRuleTransition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abortIncompleteMultipartUploadDays: pulumi.decodeOptionalInput(
        map['abortIncompleteMultipartUploadDays'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expirations: pulumi.decodeOptionalInput(
        map['expirations'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2LifecycleRuleExpiration.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      noncurrentVersionExpirations: pulumi.decodeOptionalInput(
        map['noncurrentVersionExpirations'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2LifecycleRuleNoncurrentVersionExpiration.fromMap,
        ),
      ),
      noncurrentVersionTransitions: pulumi.decodeOptionalInput(
        map['noncurrentVersionTransitions'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2LifecycleRuleNoncurrentVersionTransition.fromMap,
        ),
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitions: pulumi.decodeOptionalInput(
        map['transitions'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2LifecycleRuleTransition.fromMap,
        ),
      ),
    );
  }
}
