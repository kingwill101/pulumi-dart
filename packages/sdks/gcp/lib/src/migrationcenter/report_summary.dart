// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_all_assets_stat.dart';
import 'report_summary_group_finding.dart';

class const ReportSummary({
  /// (Output)
  /// Aggregate statistics for a collection of assets.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryAllAssetsStat>?>? allAssetsStats,

  /// (Output)
  /// Findings for each Group included in this report.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryGroupFinding>?>? groupFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allAssetsStats':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryAllAssetsStat>,
            List<Map<String, dynamic>>
          >(
            allAssetsStats,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupFindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryGroupFinding>,
            List<Map<String, dynamic>>
          >(
            groupFindings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFinding,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allAssetsStats: pulumi.decodeOptionalInput(
        map['allAssetsStats'],
        (value) =>
            pulumi.decodeObjectList(value, ReportSummaryAllAssetsStat.fromMap),
      ),
      groupFindings: pulumi.decodeOptionalInput(
        map['groupFindings'],
        (value) =>
            pulumi.decodeObjectList(value, ReportSummaryGroupFinding.fromMap),
      ),
    );
  }
}
