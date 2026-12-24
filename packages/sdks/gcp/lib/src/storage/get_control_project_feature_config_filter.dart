// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_feature_config_filter_included_cloud_storage_bucket.dart';

class const GetControlProjectFeatureConfigFilter({
  /// The buckets to include in the feature configuration.
  required final pulumi.Input<
    List<GetControlProjectFeatureConfigFilterIncludedCloudStorageBucket>
  >
  includedCloudStorageBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includedCloudStorageBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectFeatureConfigFilterIncludedCloudStorageBucket
            >,
            List<Map<String, dynamic>>
          >(
            includedCloudStorageBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectFeatureConfigFilterIncludedCloudStorageBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includedCloudStorageBuckets: pulumi.decodeInput(
        map['includedCloudStorageBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectFeatureConfigFilterIncludedCloudStorageBucket
              .fromMap,
        ),
      ),
    );
  }
}
