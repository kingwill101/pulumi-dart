// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_configuration_rule_abort_incomplete_multipart_upload_s3_control.dart';
import 'bucket_lifecycle_configuration_rule_expiration_s3_control.dart';
import 'bucket_lifecycle_configuration_rule_filter_s3_control.dart';

class const BucketLifecycleConfigurationRuleS3Control({
  /// Configuration block containing settings for abort incomplete multipart upload. See `abortIncompleteMultipartUpload` below.
  final pulumi.Input<
    BucketLifecycleConfigurationRuleAbortIncompleteMultipartUploadS3Control?
  >?
  abortIncompleteMultipartUpload,

  /// Configuration block containing settings for expiration of objects. See `expiration` below.
  final pulumi.Input<BucketLifecycleConfigurationRuleExpirationS3Control?>?
  expiration,

  /// Configuration block containing settings for filtering. See `filter` below.
  final pulumi.Input<BucketLifecycleConfigurationRuleFilterS3Control?>? filter,

  /// Unique identifier for the rule.
  required final pulumi.Input<String> id,

  /// Status of the rule. Valid values: `Enabled` and `Disabled`. Defaults to `Enabled`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortIncompleteMultipartUpload':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationRuleAbortIncompleteMultipartUploadS3Control,
            Map<String, dynamic>
          >(abortIncompleteMultipartUpload, (value) => value.toMap()),
      'expiration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationRuleExpirationS3Control,
            Map<String, dynamic>
          >(expiration, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationRuleFilterS3Control,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': id,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abortIncompleteMultipartUpload: pulumi.decodeOptionalObjectInput(
        map['abortIncompleteMultipartUpload'],
        BucketLifecycleConfigurationRuleAbortIncompleteMultipartUploadS3Control
            .fromMap,
      ),
      expiration: pulumi.decodeOptionalObjectInput(
        map['expiration'],
        BucketLifecycleConfigurationRuleExpirationS3Control.fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        BucketLifecycleConfigurationRuleFilterS3Control.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
