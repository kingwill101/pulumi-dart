// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_other_cloud_target_filter_single_resource_amazon_s3_bucket_aws_account.dart';

class const PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResourceAmazonS3Bucket({
  /// The AWS account.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResourceAmazonS3BucketAwsAccount?
  >?
  awsAccount,

  /// The bucket name.
  final pulumi.Input<String?>? bucketName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccount':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResourceAmazonS3BucketAwsAccount,
            Map<String, dynamic>
          >(awsAccount, (value) => value.toMap()),
      'bucketName': ?bucketName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccount: pulumi.decodeOptionalObjectInput(
        map['awsAccount'],
        PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResourceAmazonS3BucketAwsAccount
            .fromMap,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
    );
  }
}
