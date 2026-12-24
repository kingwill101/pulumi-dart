// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_asset_aggregate_stats_response_migrationcenter_v1alpha1.dart';
import 'report_summary_group_finding_response_migrationcenter_v1alpha1.dart';

/// Describes the Summary view of a Report, which contains aggregated values for all the groups and preference sets included in this Report.
class const ReportSummaryResponseMigrationcenterV1alpha1({
  /// Aggregate statistics for all the assets across all the groups.
  required final pulumi.Input<
    ReportSummaryAssetAggregateStatsResponseMigrationcenterV1alpha1
  >
  allAssetsStats,

  /// Findings for each Group included in this report.
  required final pulumi.Input<
    List<ReportSummaryGroupFindingResponseMigrationcenterV1alpha1>
  >
  groupFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allAssetsStats':
          pulumi.Input.mapInputValue<
            ReportSummaryAssetAggregateStatsResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(allAssetsStats, (value) => value.toMap()),
      'groupFindings':
          pulumi.Input.mapInputValue<
            List<ReportSummaryGroupFindingResponseMigrationcenterV1alpha1>,
            List<Map<String, dynamic>>
          >(
            groupFindings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allAssetsStats: pulumi.decodeObjectInput(
        map['allAssetsStats'],
        ReportSummaryAssetAggregateStatsResponseMigrationcenterV1alpha1.fromMap,
      ),
      groupFindings: pulumi.decodeInput(
        map['groupFindings'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingResponseMigrationcenterV1alpha1.fromMap,
        ),
      ),
    );
  }
}
