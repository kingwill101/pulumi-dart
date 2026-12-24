// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_all_assets_stat_core_count_histogram.dart';
import 'report_summary_all_assets_stat_memory_bytes_histogram.dart';
import 'report_summary_all_assets_stat_memory_utilization_chart.dart';
import 'report_summary_all_assets_stat_operating_system.dart';
import 'report_summary_all_assets_stat_software_instance.dart';
import 'report_summary_all_assets_stat_storage_bytes_histogram.dart';
import 'report_summary_all_assets_stat_storage_utilization_chart.dart';

class const ReportSummaryAllAssetsStat({
  /// (Output)
  /// A Histogram Chart shows a distribution of values into buckets, showing
  /// a count of values which fall into a bucket.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryAllAssetsStatCoreCountHistogram>?>?
  coreCountHistograms,

  /// (Output)
  /// A Histogram Chart shows a distribution of values into buckets, showing
  /// a count of values which fall into a bucket.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryAllAssetsStatMemoryBytesHistogram>?>?
  memoryBytesHistograms,

  /// (Output)
  /// Utilization Chart is a specific type of visualization which displays
  /// a metric classified into "Used" and "Free" buckets.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryAllAssetsStatMemoryUtilizationChart>?>?
  memoryUtilizationCharts,

  /// (Output)
  /// Describes a collection of data points rendered as a Chart.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryAllAssetsStatOperatingSystem>?>?
  operatingSystems,

  /// (Output)
  /// Describes a collection of data points rendered as a Chart.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryAllAssetsStatSoftwareInstance>?>?
  softwareInstances,

  /// (Output)
  /// A Histogram Chart shows a distribution of values into buckets, showing
  /// a count of values which fall into a bucket.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryAllAssetsStatStorageBytesHistogram>?>?
  storageBytesHistograms,

  /// (Output)
  /// Utilization Chart is a specific type of visualization which displays
  /// a metric classified into "Used" and "Free" buckets.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryAllAssetsStatStorageUtilizationChart>?>?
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
            List<ReportSummaryAllAssetsStatCoreCountHistogram>,
            List<Map<String, dynamic>>
          >(
            coreCountHistograms,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStatCoreCountHistogram,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryBytesHistograms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryAllAssetsStatMemoryBytesHistogram>,
            List<Map<String, dynamic>>
          >(
            memoryBytesHistograms,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStatMemoryBytesHistogram,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryUtilizationCharts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryAllAssetsStatMemoryUtilizationChart>,
            List<Map<String, dynamic>>
          >(
            memoryUtilizationCharts,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStatMemoryUtilizationChart,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operatingSystems':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryAllAssetsStatOperatingSystem>,
            List<Map<String, dynamic>>
          >(
            operatingSystems,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStatOperatingSystem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'softwareInstances':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryAllAssetsStatSoftwareInstance>,
            List<Map<String, dynamic>>
          >(
            softwareInstances,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStatSoftwareInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageBytesHistograms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryAllAssetsStatStorageBytesHistogram>,
            List<Map<String, dynamic>>
          >(
            storageBytesHistograms,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStatStorageBytesHistogram,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageUtilizationCharts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryAllAssetsStatStorageUtilizationChart>,
            List<Map<String, dynamic>>
          >(
            storageUtilizationCharts,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStatStorageUtilizationChart,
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
          ReportSummaryAllAssetsStatCoreCountHistogram.fromMap,
        ),
      ),
      memoryBytesHistograms: pulumi.decodeOptionalInput(
        map['memoryBytesHistograms'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryAllAssetsStatMemoryBytesHistogram.fromMap,
        ),
      ),
      memoryUtilizationCharts: pulumi.decodeOptionalInput(
        map['memoryUtilizationCharts'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryAllAssetsStatMemoryUtilizationChart.fromMap,
        ),
      ),
      operatingSystems: pulumi.decodeOptionalInput(
        map['operatingSystems'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryAllAssetsStatOperatingSystem.fromMap,
        ),
      ),
      softwareInstances: pulumi.decodeOptionalInput(
        map['softwareInstances'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryAllAssetsStatSoftwareInstance.fromMap,
        ),
      ),
      storageBytesHistograms: pulumi.decodeOptionalInput(
        map['storageBytesHistograms'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryAllAssetsStatStorageBytesHistogram.fromMap,
        ),
      ),
      storageUtilizationCharts: pulumi.decodeOptionalInput(
        map['storageUtilizationCharts'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryAllAssetsStatStorageUtilizationChart.fromMap,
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
