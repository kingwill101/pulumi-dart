// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_other_cloud_target_filter_collection_include_regexes_pattern_amazon_s3_bucket_regex_aws_account_regex.dart';

class const PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollectionIncludeRegexesPatternAmazonS3BucketRegex({
  /// The AWS account regex
  final pulumi.Input<
    PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollectionIncludeRegexesPatternAmazonS3BucketRegexAwsAccountRegex?
  >?
  awsAccountRegex,

  /// Regex to test the bucket name against. If empty, all buckets match.
  final pulumi.Input<String?>? bucketNameRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountRegex':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollectionIncludeRegexesPatternAmazonS3BucketRegexAwsAccountRegex,
            Map<String, dynamic>
          >(awsAccountRegex, (value) => value.toMap()),
      'bucketNameRegex': ?bucketNameRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountRegex: pulumi.decodeOptionalObjectInput(
        map['awsAccountRegex'],
        PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollectionIncludeRegexesPatternAmazonS3BucketRegexAwsAccountRegex
            .fromMap,
      ),
      bucketNameRegex: pulumi.decodeOptionalInput(
        map['bucketNameRegex'],
        pulumi.decodeString,
      ),
    );
  }
}
