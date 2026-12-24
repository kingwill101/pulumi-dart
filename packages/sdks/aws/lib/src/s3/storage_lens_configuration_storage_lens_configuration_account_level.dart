// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration_account_level_activity_metrics.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_advanced_cost_optimization_metrics.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_advanced_data_protection_metrics.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_advanced_performance_metrics.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_bucket_level.dart';
import 'storage_lens_configuration_storage_lens_configuration_account_level_detailed_status_code_metrics.dart';

class const StorageLensConfigurationStorageLensConfigurationAccountLevel({
  /// S3 Storage Lens activity metrics. See `activityMetrics` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelActivityMetrics?
  >?
  activityMetrics,

  /// Advanced cost-optimization metrics for S3 Storage Lens. See `advancedCostOptimizationMetrics` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelAdvancedCostOptimizationMetrics?
  >?
  advancedCostOptimizationMetrics,

  /// Advanced data-protection metrics for S3 Storage Lens. See `advancedDataProtectionMetrics` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelAdvancedDataProtectionMetrics?
  >?
  advancedDataProtectionMetrics,

  /// Advanced performance metrics for S3 Storage Lens. See `advancedPerformanceMetrics` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelAdvancedPerformanceMetrics?
  >?
  advancedPerformanceMetrics,

  /// S3 Storage Lens bucket-level configuration. See `bucketLevel` below for more details.
  required final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevel
  >
  bucketLevel,

  /// Detailed status code metrics for S3 Storage Lens. See `detailedStatusCodeMetrics` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationAccountLevelDetailedStatusCodeMetrics?
  >?
  detailedStatusCodeMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelActivityMetrics,
            Map<String, dynamic>
          >(activityMetrics, (value) => value.toMap()),
      'advancedCostOptimizationMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelAdvancedCostOptimizationMetrics,
            Map<String, dynamic>
          >(advancedCostOptimizationMetrics, (value) => value.toMap()),
      'advancedDataProtectionMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelAdvancedDataProtectionMetrics,
            Map<String, dynamic>
          >(advancedDataProtectionMetrics, (value) => value.toMap()),
      'advancedPerformanceMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelAdvancedPerformanceMetrics,
            Map<String, dynamic>
          >(advancedPerformanceMetrics, (value) => value.toMap()),
      'bucketLevel':
          pulumi.Input.mapInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevel,
            Map<String, dynamic>
          >(bucketLevel, (value) => value.toMap()),
      'detailedStatusCodeMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationAccountLevelDetailedStatusCodeMetrics,
            Map<String, dynamic>
          >(detailedStatusCodeMetrics, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityMetrics: pulumi.decodeOptionalObjectInput(
        map['activityMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelActivityMetrics
            .fromMap,
      ),
      advancedCostOptimizationMetrics: pulumi.decodeOptionalObjectInput(
        map['advancedCostOptimizationMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelAdvancedCostOptimizationMetrics
            .fromMap,
      ),
      advancedDataProtectionMetrics: pulumi.decodeOptionalObjectInput(
        map['advancedDataProtectionMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelAdvancedDataProtectionMetrics
            .fromMap,
      ),
      advancedPerformanceMetrics: pulumi.decodeOptionalObjectInput(
        map['advancedPerformanceMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelAdvancedPerformanceMetrics
            .fromMap,
      ),
      bucketLevel: pulumi.decodeObjectInput(
        map['bucketLevel'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevel
            .fromMap,
      ),
      detailedStatusCodeMetrics: pulumi.decodeOptionalObjectInput(
        map['detailedStatusCodeMetrics'],
        StorageLensConfigurationStorageLensConfigurationAccountLevelDetailedStatusCodeMetrics
            .fromMap,
      ),
    );
  }
}
