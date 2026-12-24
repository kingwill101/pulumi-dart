// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_insights_dataset_config_include_cloud_storage_bucket_cloud_storage_bucket.dart';

class const GetInsightsDatasetConfigIncludeCloudStorageBucket({
  /// The list of cloud storage buckets/bucket prefix regexes to include in the DatasetConfig.
  required final pulumi.Input<
    List<GetInsightsDatasetConfigIncludeCloudStorageBucketCloudStorageBucket>
  >
  cloudStorageBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudStorageBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetInsightsDatasetConfigIncludeCloudStorageBucketCloudStorageBucket
            >,
            List<Map<String, dynamic>>
          >(
            cloudStorageBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetInsightsDatasetConfigIncludeCloudStorageBucketCloudStorageBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudStorageBuckets: pulumi.decodeInput(
        map['cloudStorageBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsDatasetConfigIncludeCloudStorageBucketCloudStorageBucket
              .fromMap,
        ),
      ),
    );
  }
}
