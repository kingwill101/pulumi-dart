// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_dataset_config_exclude_cloud_storage_buckets_cloud_storage_bucket.dart';

class const InsightsDatasetConfigExcludeCloudStorageBuckets({
  /// The list of cloud storage buckets/bucket prefix regexes to exclude in the DatasetConfig.
  /// Structure is documented below.
  required final pulumi.Input<
    List<InsightsDatasetConfigExcludeCloudStorageBucketsCloudStorageBucket>
  >
  cloudStorageBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudStorageBuckets':
          pulumi.Input.mapInputValue<
            List<
              InsightsDatasetConfigExcludeCloudStorageBucketsCloudStorageBucket
            >,
            List<Map<String, dynamic>>
          >(
            cloudStorageBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  InsightsDatasetConfigExcludeCloudStorageBucketsCloudStorageBucket,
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
          InsightsDatasetConfigExcludeCloudStorageBucketsCloudStorageBucket
              .fromMap,
        ),
      ),
    );
  }
}
