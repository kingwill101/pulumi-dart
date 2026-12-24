// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_project_feature_config_filter_included_cloud_storage_buckets.dart';

class const ControlProjectFeatureConfigFilter({
  /// The buckets to include in the feature configuration.
  /// Structure is documented below.
  required final pulumi.Input<
    ControlProjectFeatureConfigFilterIncludedCloudStorageBuckets
  >
  includedCloudStorageBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includedCloudStorageBuckets':
          pulumi.Input.mapInputValue<
            ControlProjectFeatureConfigFilterIncludedCloudStorageBuckets,
            Map<String, dynamic>
          >(includedCloudStorageBuckets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includedCloudStorageBuckets: pulumi.decodeObjectInput(
        map['includedCloudStorageBuckets'],
        ControlProjectFeatureConfigFilterIncludedCloudStorageBuckets.fromMap,
      ),
    );
  }
}
