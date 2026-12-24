// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_rule_expiration.dart';
import 'bucket_lifecycle_rule_noncurrent_version_expiration.dart';
import 'bucket_lifecycle_rule_noncurrent_version_transition.dart';
import 'bucket_lifecycle_rule_transition.dart';

class const BucketLifecycleRule({
  /// Number of days after initiating a multipart upload when the multipart upload must be completed.
  final pulumi.Input<int?>? abortIncompleteMultipartUploadDays,

  /// Lifecycle rule status.
  required final pulumi.Input<bool> enabled,

  /// Configuration of the object expiration. See `expiration` Block below for details.
  final pulumi.Input<BucketLifecycleRuleExpiration?>? expiration,

  /// Unique identifier for the rule. Must be less than or equal to 255 characters in length.
  final pulumi.Input<String?>? id,

  /// When noncurrent object versions expire. See `noncurrentVersionExpiration` Block below for details.
  final pulumi.Input<BucketLifecycleRuleNoncurrentVersionExpiration?>?
  noncurrentVersionExpiration,

  /// When noncurrent object versions transition. See `noncurrentVersionTransition` Block below for details.
  final pulumi.Input<List<BucketLifecycleRuleNoncurrentVersionTransition>?>?
  noncurrentVersionTransitions,

  /// Object key prefix identifying one or more objects to which the rule applies.
  final pulumi.Input<String?>? prefix,

  /// Object tags key and value.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration of the object transition. See `transition` Block below for details.
  final pulumi.Input<List<BucketLifecycleRuleTransition>?>? transitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortIncompleteMultipartUploadDays': ?abortIncompleteMultipartUploadDays,
      'enabled': enabled,
      'expiration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleRuleExpiration,
            Map<String, dynamic>
          >(expiration, (value) => value.toMap()),
      'id': ?id,
      'noncurrentVersionExpiration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleRuleNoncurrentVersionExpiration,
            Map<String, dynamic>
          >(noncurrentVersionExpiration, (value) => value.toMap()),
      'noncurrentVersionTransitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketLifecycleRuleNoncurrentVersionTransition>,
            List<Map<String, dynamic>>
          >(
            noncurrentVersionTransitions,
            (value) =>
                pulumi.Input.encodeList<
                  BucketLifecycleRuleNoncurrentVersionTransition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefix': ?prefix,
      'tags': ?tags,
      'transitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketLifecycleRuleTransition>,
            List<Map<String, dynamic>>
          >(
            transitions,
            (value) =>
                pulumi.Input.encodeList<
                  BucketLifecycleRuleTransition,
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
      expiration: pulumi.decodeOptionalObjectInput(
        map['expiration'],
        BucketLifecycleRuleExpiration.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      noncurrentVersionExpiration: pulumi.decodeOptionalObjectInput(
        map['noncurrentVersionExpiration'],
        BucketLifecycleRuleNoncurrentVersionExpiration.fromMap,
      ),
      noncurrentVersionTransitions: pulumi.decodeOptionalInput(
        map['noncurrentVersionTransitions'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketLifecycleRuleNoncurrentVersionTransition.fromMap,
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
          BucketLifecycleRuleTransition.fromMap,
        ),
      ),
    );
  }
}
