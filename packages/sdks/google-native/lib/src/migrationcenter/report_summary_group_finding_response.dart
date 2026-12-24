// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_asset_aggregate_stats_response.dart';
import 'report_summary_group_preference_set_finding_response.dart';

/// Summary Findings for a specific Group.
class const ReportSummaryGroupFindingResponse({
  /// Summary statistics for all the assets in this group.
  required final pulumi.Input<ReportSummaryAssetAggregateStatsResponse>
  assetAggregateStats,

  /// Description for the Group.
  required final pulumi.Input<String> description,

  /// Display Name for the Group.
  required final pulumi.Input<String> displayName,

  /// This field is deprecated, do not rely on it having a value.
  required final pulumi.Input<String> overlappingAssetCount,

  /// Findings for each of the PreferenceSets for this group.
  required final pulumi.Input<
    List<ReportSummaryGroupPreferenceSetFindingResponse>
  >
  preferenceSetFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetAggregateStats':
          pulumi.Input.mapInputValue<
            ReportSummaryAssetAggregateStatsResponse,
            Map<String, dynamic>
          >(assetAggregateStats, (value) => value.toMap()),
      'description': description,
      'displayName': displayName,
      'overlappingAssetCount': overlappingAssetCount,
      'preferenceSetFindings':
          pulumi.Input.mapInputValue<
            List<ReportSummaryGroupPreferenceSetFindingResponse>,
            List<Map<String, dynamic>>
          >(
            preferenceSetFindings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupPreferenceSetFindingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetAggregateStats: pulumi.decodeObjectInput(
        map['assetAggregateStats'],
        ReportSummaryAssetAggregateStatsResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      overlappingAssetCount: pulumi.decodeInput(
        map['overlappingAssetCount'],
        pulumi.decodeString,
      ),
      preferenceSetFindings: pulumi.decodeInput(
        map['preferenceSetFindings'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupPreferenceSetFindingResponse.fromMap,
        ),
      ),
    );
  }
}
