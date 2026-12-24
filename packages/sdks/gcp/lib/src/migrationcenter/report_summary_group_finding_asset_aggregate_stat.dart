// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_group_finding_asset_aggregate_stat_core_count_histogram.dart';
import 'report_summary_group_finding_asset_aggregate_stat_memory_bytes_histogram.dart';
import 'report_summary_group_finding_asset_aggregate_stat_memory_utilization_chart.dart';
import 'report_summary_group_finding_asset_aggregate_stat_operating_system.dart';
import 'report_summary_group_finding_asset_aggregate_stat_software_instance.dart';
import 'report_summary_group_finding_asset_aggregate_stat_storage_bytes_histogram.dart';
import 'report_summary_group_finding_asset_aggregate_stat_storage_utilization_chart.dart';

class const ReportSummaryGroupFindingAssetAggregateStat({
  /// (Output)
  /// A Histogram Chart shows a distribution of values into buckets, showing
  /// a count of values which fall into a bucket.
  /// Structure is documented below.
  final pulumi.Input<
    List<ReportSummaryGroupFindingAssetAggregateStatCoreCountHistogram>?
  >?
  coreCountHistograms,

  /// (Output)
  /// A Histogram Chart shows a distribution of values into buckets, showing
  /// a count of values which fall into a bucket.
  /// Structure is documented below.
  final pulumi.Input<
    List<ReportSummaryGroupFindingAssetAggregateStatMemoryBytesHistogram>?
  >?
  memoryBytesHistograms,

  /// (Output)
  /// Utilization Chart is a specific type of visualization which displays
  /// a metric classified into "Used" and "Free" buckets.
  /// Structure is documented below.
  final pulumi.Input<
    List<ReportSummaryGroupFindingAssetAggregateStatMemoryUtilizationChart>?
  >?
  memoryUtilizationCharts,

  /// (Output)
  /// Describes a collection of data points rendered as a Chart.
  /// Structure is documented below.
  final pulumi.Input<
    List<ReportSummaryGroupFindingAssetAggregateStatOperatingSystem>?
  >?
  operatingSystems,

  /// (Output)
  /// Describes a collection of data points rendered as a Chart.
  /// Structure is documented below.
  final pulumi.Input<
    List<ReportSummaryGroupFindingAssetAggregateStatSoftwareInstance>?
  >?
  softwareInstances,

  /// (Output)
  /// A Histogram Chart shows a distribution of values into buckets, showing
  /// a count of values which fall into a bucket.
  /// Structure is documented below.
  final pulumi.Input<
    List<ReportSummaryGroupFindingAssetAggregateStatStorageBytesHistogram>?
  >?
  storageBytesHistograms,

  /// (Output)
  /// Utilization Chart is a specific type of visualization which displays
  /// a metric classified into "Used" and "Free" buckets.
  /// Structure is documented below.
  final pulumi.Input<
    List<ReportSummaryGroupFindingAssetAggregateStatStorageUtilizationChart>?
  >?
  storageUtilizationCharts,

  /// (Output)
  /// Count of the number of unique assets in this collection.
  final pulumi.Input<String?>? totalAssets,

  /// (Output)
  /// Sum of the CPU core count of all the assets in this collection.
  final pulumi.Input<String?>? totalCores,

  /// (Output)
  /// Sum of the memory in bytes of all the assets in this collection.
  final pulumi.Input<String?>? totalMemoryBytes,

  /// (Output)
  /// Sum of persistent storage in bytes of all the assets in this collection.
  final pulumi.Input<String?>? totalStorageBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreCountHistograms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryGroupFindingAssetAggregateStatCoreCountHistogram>,
            List<Map<String, dynamic>>
          >(
            coreCountHistograms,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingAssetAggregateStatCoreCountHistogram,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryBytesHistograms':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingAssetAggregateStatMemoryBytesHistogram
            >,
            List<Map<String, dynamic>>
          >(
            memoryBytesHistograms,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingAssetAggregateStatMemoryBytesHistogram,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryUtilizationCharts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingAssetAggregateStatMemoryUtilizationChart
            >,
            List<Map<String, dynamic>>
          >(
            memoryUtilizationCharts,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingAssetAggregateStatMemoryUtilizationChart,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operatingSystems':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryGroupFindingAssetAggregateStatOperatingSystem>,
            List<Map<String, dynamic>>
          >(
            operatingSystems,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingAssetAggregateStatOperatingSystem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'softwareInstances':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryGroupFindingAssetAggregateStatSoftwareInstance>,
            List<Map<String, dynamic>>
          >(
            softwareInstances,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingAssetAggregateStatSoftwareInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageBytesHistograms':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingAssetAggregateStatStorageBytesHistogram
            >,
            List<Map<String, dynamic>>
          >(
            storageBytesHistograms,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingAssetAggregateStatStorageBytesHistogram,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageUtilizationCharts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingAssetAggregateStatStorageUtilizationChart
            >,
            List<Map<String, dynamic>>
          >(
            storageUtilizationCharts,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingAssetAggregateStatStorageUtilizationChart,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalAssets': ?totalAssets,
      'totalCores': ?totalCores,
      'totalMemoryBytes': ?totalMemoryBytes,
      'totalStorageBytes': ?totalStorageBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreCountHistograms: pulumi.decodeOptionalInput(
        map['coreCountHistograms'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingAssetAggregateStatCoreCountHistogram.fromMap,
        ),
      ),
      memoryBytesHistograms: pulumi.decodeOptionalInput(
        map['memoryBytesHistograms'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingAssetAggregateStatMemoryBytesHistogram
              .fromMap,
        ),
      ),
      memoryUtilizationCharts: pulumi.decodeOptionalInput(
        map['memoryUtilizationCharts'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingAssetAggregateStatMemoryUtilizationChart
              .fromMap,
        ),
      ),
      operatingSystems: pulumi.decodeOptionalInput(
        map['operatingSystems'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingAssetAggregateStatOperatingSystem.fromMap,
        ),
      ),
      softwareInstances: pulumi.decodeOptionalInput(
        map['softwareInstances'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingAssetAggregateStatSoftwareInstance.fromMap,
        ),
      ),
      storageBytesHistograms: pulumi.decodeOptionalInput(
        map['storageBytesHistograms'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingAssetAggregateStatStorageBytesHistogram
              .fromMap,
        ),
      ),
      storageUtilizationCharts: pulumi.decodeOptionalInput(
        map['storageUtilizationCharts'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingAssetAggregateStatStorageUtilizationChart
              .fromMap,
        ),
      ),
      totalAssets: pulumi.decodeOptionalInput(
        map['totalAssets'],
        pulumi.decodeString,
      ),
      totalCores: pulumi.decodeOptionalInput(
        map['totalCores'],
        pulumi.decodeString,
      ),
      totalMemoryBytes: pulumi.decodeOptionalInput(
        map['totalMemoryBytes'],
        pulumi.decodeString,
      ),
      totalStorageBytes: pulumi.decodeOptionalInput(
        map['totalStorageBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
