// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration_account_level_bucket_level_prefix_level_storage_metrics.dart';

class const StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelPrefixLevel({
  /// Prefix-level storage metrics for S3 Storage Lens. See `storageMetrics` below for more details.
  required final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelPrefixLevelStorageMetrics
  >
  storageMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageMetrics':
          pulumi.Input.mapInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelPrefixLevelStorageMetrics,
            Map<String, dynamic>
          >(storageMetrics, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageMetrics: pulumi.decodeObjectInput(
        map['storageMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelPrefixLevelStorageMetrics
            .fromMap,
      ),
    );
  }
}
