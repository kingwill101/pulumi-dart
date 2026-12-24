// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_configuration_rule_abort_incomplete_multipart_upload.dart';
import 'bucket_lifecycle_configuration_rule_expiration.dart';
import 'bucket_lifecycle_configuration_rule_filter.dart';
import 'bucket_lifecycle_configuration_rule_noncurrent_version_expiration.dart';
import 'bucket_lifecycle_configuration_rule_noncurrent_version_transition.dart';
import 'bucket_lifecycle_configuration_rule_transition.dart';

class const BucketLifecycleConfigurationRule({
  /// Configuration block that specifies the days since the initiation of an incomplete multipart upload that Amazon S3 will wait before permanently removing all parts of the upload. See below.
  final pulumi.Input<
    BucketLifecycleConfigurationRuleAbortIncompleteMultipartUpload?
  >?
  abortIncompleteMultipartUpload,

  /// Configuration block that specifies the expiration for the lifecycle of the object in the form of date, days and, whether the object has a delete marker. See below.
  final pulumi.Input<BucketLifecycleConfigurationRuleExpiration?>? expiration,

  /// Configuration block used to identify objects that a Lifecycle Rule applies to. See below.
  final pulumi.Input<BucketLifecycleConfigurationRuleFilter?>? filter,

  /// Unique identifier for the rule. The value cannot be longer than 255 characters.
  required final pulumi.Input<String> id,

  /// Configuration block that specifies when noncurrent object versions expire. See below.
  final pulumi.Input<
    BucketLifecycleConfigurationRuleNoncurrentVersionExpiration?
  >?
  noncurrentVersionExpiration,

  /// Set of configuration blocks that specify the transition rule for the lifecycle rule that describes when noncurrent objects transition to a specific storage class. See below.
  final pulumi.Input<
    List<BucketLifecycleConfigurationRuleNoncurrentVersionTransition>?
  >?
  noncurrentVersionTransitions,

  /// Prefix identifying one or more objects to which the rule applies. Use `filter` instead, as this has been deprecated by Amazon S3.
  final pulumi.Input<String?>? prefix,

  /// Whether the rule is currently being applied. Valid values: `Enabled` or `Disabled`.
  required final pulumi.Input<String> status,

  /// Set of configuration blocks that specify when an Amazon S3 object transitions to a specified storage class. See below.
  final pulumi.Input<List<BucketLifecycleConfigurationRuleTransition>?>?
  transitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortIncompleteMultipartUpload':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationRuleAbortIncompleteMultipartUpload,
            Map<String, dynamic>
          >(abortIncompleteMultipartUpload, (value) => value.toMap()),
      'expiration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationRuleExpiration,
            Map<String, dynamic>
          >(expiration, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationRuleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': id,
      'noncurrentVersionExpiration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationRuleNoncurrentVersionExpiration,
            Map<String, dynamic>
          >(noncurrentVersionExpiration, (value) => value.toMap()),
      'noncurrentVersionTransitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketLifecycleConfigurationRuleNoncurrentVersionTransition>,
            List<Map<String, dynamic>>
          >(
            noncurrentVersionTransitions,
            (value) =>
                pulumi.Input.encodeList<
                  BucketLifecycleConfigurationRuleNoncurrentVersionTransition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefix': ?prefix,
      'status': status,
      'transitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketLifecycleConfigurationRuleTransition>,
            List<Map<String, dynamic>>
          >(
            transitions,
            (value) =>
                pulumi.Input.encodeList<
                  BucketLifecycleConfigurationRuleTransition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abortIncompleteMultipartUpload: pulumi.decodeOptionalObjectInput(
        map['abortIncompleteMultipartUpload'],
        BucketLifecycleConfigurationRuleAbortIncompleteMultipartUpload.fromMap,
      ),
      expiration: pulumi.decodeOptionalObjectInput(
        map['expiration'],
        BucketLifecycleConfigurationRuleExpiration.fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        BucketLifecycleConfigurationRuleFilter.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      noncurrentVersionExpiration: pulumi.decodeOptionalObjectInput(
        map['noncurrentVersionExpiration'],
        BucketLifecycleConfigurationRuleNoncurrentVersionExpiration.fromMap,
      ),
      noncurrentVersionTransitions: pulumi.decodeOptionalInput(
        map['noncurrentVersionTransitions'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketLifecycleConfigurationRuleNoncurrentVersionTransition.fromMap,
        ),
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      transitions: pulumi.decodeOptionalInput(
        map['transitions'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketLifecycleConfigurationRuleTransition.fromMap,
        ),
      ),
    );
  }
}
