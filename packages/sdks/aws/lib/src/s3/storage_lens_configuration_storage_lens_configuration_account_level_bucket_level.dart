// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration_account_level_bucket_level_activity_metrics.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_bucket_level_advanced_cost_optimization_metrics.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_bucket_level_advanced_data_protection_metrics.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_bucket_level_advanced_performance_metrics.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_bucket_level_detailed_status_code_metrics.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_bucket_level_prefix_level.dart';

class const StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevel({
  /// S3 Storage Lens activity metrics. See `activityMetrics` above for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelActivityMetrics?
  >?
  activityMetrics,

  /// Advanced cost-optimization metrics for S3 Storage Lens. See `advancedCostOptimizationMetrics` above for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelAdvancedCostOptimizationMetrics?
  >?
  advancedCostOptimizationMetrics,

  /// Advanced data-protection metrics for S3 Storage Lens. See `advancedDataProtectionMetrics` above for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelAdvancedDataProtectionMetrics?
  >?
  advancedDataProtectionMetrics,

  /// Advanced performance metrics for S3 Storage Lens. See `advancedPerformanceMetrics` above for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelAdvancedPerformanceMetrics?
  >?
  advancedPerformanceMetrics,

  /// Detailed status code metrics for S3 Storage Lens. See `detailedStatusCodeMetrics` above for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelDetailedStatusCodeMetrics?
  >?
  detailedStatusCodeMetrics,

  /// Prefix-level metrics for S3 Storage Lens. See `prefixLevel` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelPrefixLevel?
  >?
  prefixLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelActivityMetrics,
            Map<String, dynamic>
          >(activityMetrics, (value) => value.toMap()),
      'advancedCostOptimizationMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelAdvancedCostOptimizationMetrics,
            Map<String, dynamic>
          >(advancedCostOptimizationMetrics, (value) => value.toMap()),
      'advancedDataProtectionMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelAdvancedDataProtectionMetrics,
            Map<String, dynamic>
          >(advancedDataProtectionMetrics, (value) => value.toMap()),
      'advancedPerformanceMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelAdvancedPerformanceMetrics,
            Map<String, dynamic>
          >(advancedPerformanceMetrics, (value) => value.toMap()),
      'detailedStatusCodeMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelDetailedStatusCodeMetrics,
            Map<String, dynamic>
          >(detailedStatusCodeMetrics, (value) => value.toMap()),
      'prefixLevel':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelPrefixLevel,
            Map<String, dynamic>
          >(prefixLevel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityMetrics: pulumi.decodeOptionalObjectInput(
        map['activityMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelActivityMetrics
            .fromMap,
      ),
      advancedCostOptimizationMetrics: pulumi.decodeOptionalObjectInput(
        map['advancedCostOptimizationMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelAdvancedCostOptimizationMetrics
            .fromMap,
      ),
      advancedDataProtectionMetrics: pulumi.decodeOptionalObjectInput(
        map['advancedDataProtectionMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelAdvancedDataProtectionMetrics
            .fromMap,
      ),
      advancedPerformanceMetrics: pulumi.decodeOptionalObjectInput(
        map['advancedPerformanceMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelAdvancedPerformanceMetrics
            .fromMap,
      ),
      detailedStatusCodeMetrics: pulumi.decodeOptionalObjectInput(
        map['detailedStatusCodeMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelDetailedStatusCodeMetrics
            .fromMap,
      ),
      prefixLevel: pulumi.decodeOptionalObjectInput(
        map['prefixLevel'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelPrefixLevel
            .fromMap,
      ),
    );
  }
}
