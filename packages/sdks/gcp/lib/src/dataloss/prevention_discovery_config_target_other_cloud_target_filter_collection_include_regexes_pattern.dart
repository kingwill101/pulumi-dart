// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_other_cloud_target_filter_collection_include_regexes_pattern_amazon_s3_bucket_regex.dart';

class const PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollectionIncludeRegexesPattern({
  /// Regex for Cloud Storage.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedTargetsOtherCloudTargetFilterCollectionIncludeRegexesPatternsAmazonS3BucketRegex"&gt;&lt;/a&gt;The `amazonS3BucketRegex` block supports:
  final pulumi.Input<
    PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollectionIncludeRegexesPatternAmazonS3BucketRegex?
  >?
  amazonS3BucketRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonS3BucketRegex':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollectionIncludeRegexesPatternAmazonS3BucketRegex,
            Map<String, dynamic>
          >(amazonS3BucketRegex, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonS3BucketRegex: pulumi.decodeOptionalObjectInput(
        map['amazonS3BucketRegex'],
        PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollectionIncludeRegexesPatternAmazonS3BucketRegex
            .fromMap,
      ),
    );
  }
}
