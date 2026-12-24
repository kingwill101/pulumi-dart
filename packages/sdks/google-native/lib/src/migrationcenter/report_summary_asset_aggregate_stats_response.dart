// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_chart_data_response.dart';
import 'report_summary_histogram_chart_data_response.dart';
import 'report_summary_utilization_chart_data_response.dart';

/// Aggregate statistics for a collection of assets.
class const ReportSummaryAssetAggregateStatsResponse({
  /// Histogram showing a distribution of CPU core counts.
  required final pulumi.Input<ReportSummaryHistogramChartDataResponse>
  coreCountHistogram,

  /// Histogram showing a distribution of memory sizes.
  required final pulumi.Input<ReportSummaryHistogramChartDataResponse>
  memoryBytesHistogram,

  /// Total memory split into Used/Free buckets.
  required final pulumi.Input<ReportSummaryUtilizationChartDataResponse>
  memoryUtilizationChart,

  /// Count of assets grouped by Operating System families.
  required final pulumi.Input<ReportSummaryChartDataResponse> operatingSystem,

  /// Histogram showing a distribution of memory sizes.
  required final pulumi.Input<ReportSummaryHistogramChartDataResponse>
  storageBytesHistogram,

  /// Total memory split into Used/Free buckets.
  required final pulumi.Input<ReportSummaryUtilizationChartDataResponse>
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
      'coreCountHistogram':
          pulumi.Input.mapInputValue<
            ReportSummaryHistogramChartDataResponse,
            Map<String, dynamic>
          >(coreCountHistogram, (value) => value.toMap()),
      'memoryBytesHistogram':
          pulumi.Input.mapInputValue<
            ReportSummaryHistogramChartDataResponse,
            Map<String, dynamic>
          >(memoryBytesHistogram, (value) => value.toMap()),
      'memoryUtilizationChart':
          pulumi.Input.mapInputValue<
            ReportSummaryUtilizationChartDataResponse,
            Map<String, dynamic>
          >(memoryUtilizationChart, (value) => value.toMap()),
      'operatingSystem':
          pulumi.Input.mapInputValue<
            ReportSummaryChartDataResponse,
            Map<String, dynamic>
          >(operatingSystem, (value) => value.toMap()),
      'storageBytesHistogram':
          pulumi.Input.mapInputValue<
            ReportSummaryHistogramChartDataResponse,
            Map<String, dynamic>
          >(storageBytesHistogram, (value) => value.toMap()),
      'storageUtilizationChart':
          pulumi.Input.mapInputValue<
            ReportSummaryUtilizationChartDataResponse,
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
      coreCountHistogram: pulumi.decodeObjectInput(
        map['coreCountHistogram'],
        ReportSummaryHistogramChartDataResponse.fromMap,
      ),
      memoryBytesHistogram: pulumi.decodeObjectInput(
        map['memoryBytesHistogram'],
        ReportSummaryHistogramChartDataResponse.fromMap,
      ),
      memoryUtilizationChart: pulumi.decodeObjectInput(
        map['memoryUtilizationChart'],
        ReportSummaryUtilizationChartDataResponse.fromMap,
      ),
      operatingSystem: pulumi.decodeObjectInput(
        map['operatingSystem'],
        ReportSummaryChartDataResponse.fromMap,
      ),
      storageBytesHistogram: pulumi.decodeObjectInput(
        map['storageBytesHistogram'],
        ReportSummaryHistogramChartDataResponse.fromMap,
      ),
      storageUtilizationChart: pulumi.decodeObjectInput(
        map['storageUtilizationChart'],
        ReportSummaryUtilizationChartDataResponse.fromMap,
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
