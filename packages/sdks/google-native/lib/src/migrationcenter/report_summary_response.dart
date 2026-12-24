// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_asset_aggregate_stats_response.dart';
import 'report_summary_group_finding_response.dart';

/// Describes the Summary view of a Report, which contains aggregated values for all the groups and preference sets included in this Report.
class const ReportSummaryResponse({
  /// Aggregate statistics for all the assets across all the groups.
  required final pulumi.Input<ReportSummaryAssetAggregateStatsResponse>
  allAssetsStats,

  /// Findings for each Group included in this report.
  required final pulumi.Input<List<ReportSummaryGroupFindingResponse>>
  groupFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allAssetsStats':
          pulumi.Input.mapInputValue<
            ReportSummaryAssetAggregateStatsResponse,
            Map<String, dynamic>
          >(allAssetsStats, (value) => value.toMap()),
      'groupFindings':
          pulumi.Input.mapInputValue<
            List<ReportSummaryGroupFindingResponse>,
            List<Map<String, dynamic>>
          >(
            groupFindings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allAssetsStats: pulumi.decodeObjectInput(
        map['allAssetsStats'],
        ReportSummaryAssetAggregateStatsResponse.fromMap,
      ),
      groupFindings: pulumi.decodeInput(
        map['groupFindings'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingResponse.fromMap,
        ),
      ),
    );
  }
}
