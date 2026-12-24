// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_other_cloud_target_filter_single_resource_amazon_s3_bucket.dart';

class const PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResource({
  /// Amazon S3 bucket.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedTargetsOtherCloudTargetFilterSingleResourceAmazonS3Bucket"&gt;&lt;/a&gt;The `amazonS3Bucket` block supports:
  final pulumi.Input<
    PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResourceAmazonS3Bucket?
  >?
  amazonS3Bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonS3Bucket':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResourceAmazonS3Bucket,
            Map<String, dynamic>
          >(amazonS3Bucket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonS3Bucket: pulumi.decodeOptionalObjectInput(
        map['amazonS3Bucket'],
        PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResourceAmazonS3Bucket
            .fromMap,
      ),
    );
  }
}
