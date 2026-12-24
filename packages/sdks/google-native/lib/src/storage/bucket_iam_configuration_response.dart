// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_iam_configuration_bucket_policy_only_response.dart';
import 'bucket_iam_configuration_uniform_bucket_level_access_response.dart';

/// The bucket's IAM configuration.
class const BucketIamConfigurationResponse({
  /// The bucket's uniform bucket-level access configuration. The feature was formerly known as Bucket Policy Only. For backward compatibility, this field will be populated with identical information as the uniformBucketLevelAccess field. We recommend using the uniformBucketLevelAccess field to enable and disable the feature.
  required final pulumi.Input<BucketIamConfigurationBucketPolicyOnlyResponse>
  bucketPolicyOnly,

  /// The bucket's Public Access Prevention configuration. Currently, 'inherited' and 'enforced' are supported.
  required final pulumi.Input<String> publicAccessPrevention,

  /// The bucket's uniform bucket-level access configuration.
  required final pulumi.Input<
    BucketIamConfigurationUniformBucketLevelAccessResponse
  >
  uniformBucketLevelAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketPolicyOnly':
          pulumi.Input.mapInputValue<
            BucketIamConfigurationBucketPolicyOnlyResponse,
            Map<String, dynamic>
          >(bucketPolicyOnly, (value) => value.toMap()),
      'publicAccessPrevention': publicAccessPrevention,
      'uniformBucketLevelAccess':
          pulumi.Input.mapInputValue<
            BucketIamConfigurationUniformBucketLevelAccessResponse,
            Map<String, dynamic>
          >(uniformBucketLevelAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketPolicyOnly: pulumi.decodeObjectInput(
        map['bucketPolicyOnly'],
        BucketIamConfigurationBucketPolicyOnlyResponse.fromMap,
      ),
      publicAccessPrevention: pulumi.decodeInput(
        map['publicAccessPrevention'],
        pulumi.decodeString,
      ),
      uniformBucketLevelAccess: pulumi.decodeObjectInput(
        map['uniformBucketLevelAccess'],
        BucketIamConfigurationUniformBucketLevelAccessResponse.fromMap,
      ),
    );
  }
}
