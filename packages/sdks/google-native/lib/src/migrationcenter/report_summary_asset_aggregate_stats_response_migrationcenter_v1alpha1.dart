// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_chart_data_response_migrationcenter_v1alpha1.dart';
import 'report_summary_histogram_chart_data_response_migrationcenter_v1alpha1.dart';
import 'report_summary_utilization_chart_data_response_migrationcenter_v1alpha1.dart';

/// Aggregate statistics for a collection of assets.
class const ReportSummaryAssetAggregateStatsResponseMigrationcenterV1alpha1({
  /// Count of assets grouped by age.
  required final pulumi.Input<
    ReportSummaryChartDataResponseMigrationcenterV1alpha1
  >
  assetAge,

  /// Histogram showing a distribution of CPU core counts.
  required final pulumi.Input<
    ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1
  >
  coreCountHistogram,

  /// Histogram showing a distribution of memory sizes.
  required final pulumi.Input<
    ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1
  >
  memoryBytesHistogram,

  /// Total memory split into Used/Free buckets.
  required final pulumi.Input<
    ReportSummaryChartDataResponseMigrationcenterV1alpha1
  >
  memoryUtilization,

  /// Total memory split into Used/Free buckets.
  required final pulumi.Input<
    ReportSummaryUtilizationChartDataResponseMigrationcenterV1alpha1
  >
  memoryUtilizationChart,

  /// Count of assets grouped by Operating System families.
  required final pulumi.Input<
    ReportSummaryChartDataResponseMigrationcenterV1alpha1
  >
  operatingSystem,

  /// Histogram showing a distribution of memory sizes.
  required final pulumi.Input<
    ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1
  >
  storageBytesHistogram,

  /// Total storage split into Used/Free buckets.
  required final pulumi.Input<
    ReportSummaryChartDataResponseMigrationcenterV1alpha1
  >
  storageUtilization,

  /// Total memory split into Used/Free buckets.
  required final pulumi.Input<
    ReportSummaryUtilizationChartDataResponseMigrationcenterV1alpha1
  >
  storageUtilizationChart,

  /// Count of the number of unique assets in this collection.
  required final pulumi.Input<String> totalAssets,

  /// Sum of the CPU core count of all the assets in this collection.
  required final pulumi.Input<String> totalCores,

  /// Sum of the memory in bytes of all the assets in this collection.
  required final pulumi.Input<String> totalMemoryBytes,

  /// Sum of persistent storage in bytes of all the assets in this collection.
  required final pulumi.Input<String> totalStorageBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetAge':
          pulumi.Input.mapInputValue<
            ReportSummaryChartDataResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(assetAge, (value) => value.toMap()),
      'coreCountHistogram':
          pulumi.Input.mapInputValue<
            ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(coreCountHistogram, (value) => value.toMap()),
      'memoryBytesHistogram':
          pulumi.Input.mapInputValue<
            ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(memoryBytesHistogram, (value) => value.toMap()),
      'memoryUtilization':
          pulumi.Input.mapInputValue<
            ReportSummaryChartDataResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(memoryUtilization, (value) => value.toMap()),
      'memoryUtilizationChart':
          pulumi.Input.mapInputValue<
            ReportSummaryUtilizationChartDataResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(memoryUtilizationChart, (value) => value.toMap()),
      'operatingSystem':
          pulumi.Input.mapInputValue<
            ReportSummaryChartDataResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(operatingSystem, (value) => value.toMap()),
      'storageBytesHistogram':
          pulumi.Input.mapInputValue<
            ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(storageBytesHistogram, (value) => value.toMap()),
      'storageUtilization':
          pulumi.Input.mapInputValue<
            ReportSummaryChartDataResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(storageUtilization, (value) => value.toMap()),
      'storageUtilizationChart':
          pulumi.Input.mapInputValue<
            ReportSummaryUtilizationChartDataResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(storageUtilizationChart, (value) => value.toMap()),
      'totalAssets': totalAssets,
      'totalCores': totalCores,
      'totalMemoryBytes': totalMemoryBytes,
      'totalStorageBytes': totalStorageBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetAge: pulumi.decodeObjectInput(
        map['assetAge'],
        ReportSummaryChartDataResponseMigrationcenterV1alpha1.fromMap,
      ),
      coreCountHistogram: pulumi.decodeObjectInput(
        map['coreCountHistogram'],
        ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1.fromMap,
      ),
      memoryBytesHistogram: pulumi.decodeObjectInput(
        map['memoryBytesHistogram'],
        ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1.fromMap,
      ),
      memoryUtilization: pulumi.decodeObjectInput(
        map['memoryUtilization'],
        ReportSummaryChartDataResponseMigrationcenterV1alpha1.fromMap,
      ),
      memoryUtilizationChart: pulumi.decodeObjectInput(
        map['memoryUtilizationChart'],
        ReportSummaryUtilizationChartDataResponseMigrationcenterV1alpha1
            .fromMap,
      ),
      operatingSystem: pulumi.decodeObjectInput(
        map['operatingSystem'],
        ReportSummaryChartDataResponseMigrationcenterV1alpha1.fromMap,
      ),
      storageBytesHistogram: pulumi.decodeObjectInput(
        map['storageBytesHistogram'],
        ReportSummaryHistogramChartDataResponseMigrationcenterV1alpha1.fromMap,
      ),
      storageUtilization: pulumi.decodeObjectInput(
        map['storageUtilization'],
        ReportSummaryChartDataResponseMigrationcenterV1alpha1.fromMap,
      ),
      storageUtilizationChart: pulumi.decodeObjectInput(
        map['storageUtilizationChart'],
        ReportSummaryUtilizationChartDataResponseMigrationcenterV1alpha1
            .fromMap,
      ),
      totalAssets: pulumi.decodeInput(map['totalAssets'], pulumi.decodeString),
      totalCores: pulumi.decodeInput(map['totalCores'], pulumi.decodeString),
      totalMemoryBytes: pulumi.decodeInput(
        map['totalMemoryBytes'],
        pulumi.decodeString,
      ),
      totalStorageBytes: pulumi.decodeInput(
        map['totalStorageBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
