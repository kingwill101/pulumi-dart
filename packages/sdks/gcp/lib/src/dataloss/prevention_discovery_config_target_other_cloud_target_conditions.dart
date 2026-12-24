// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_other_cloud_target_conditions_amazon_s3_bucket_conditions.dart';

class const PreventionDiscoveryConfigTargetOtherCloudTargetConditions({
  /// Amazon S3 bucket conditions.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedTargetsOtherCloudTargetConditionsAmazonS3BucketConditions"&gt;&lt;/a&gt;The `amazonS3BucketConditions` block supports:
  final pulumi.Input<
    PreventionDiscoveryConfigTargetOtherCloudTargetConditionsAmazonS3BucketConditions?
  >?
  amazonS3BucketConditions,

  /// Duration format.  Minimum age a resource must be before a profile can be generated. Value must be 1 hour or greater. Minimum age is not supported for Azure Blob Storage containers.
  final pulumi.Input<String?>? minAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonS3BucketConditions':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetOtherCloudTargetConditionsAmazonS3BucketConditions,
            Map<String, dynamic>
          >(amazonS3BucketConditions, (value) => value.toMap()),
      'minAge': ?minAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonS3BucketConditions: pulumi.decodeOptionalObjectInput(
        map['amazonS3BucketConditions'],
        PreventionDiscoveryConfigTargetOtherCloudTargetConditionsAmazonS3BucketConditions
            .fromMap,
      ),
      minAge: pulumi.decodeOptionalInput(map['minAge'], pulumi.decodeString),
    );
  }
}
