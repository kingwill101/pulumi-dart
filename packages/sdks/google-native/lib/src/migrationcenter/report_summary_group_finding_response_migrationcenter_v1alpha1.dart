// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_asset_aggregate_stats_response_migrationcenter_v1alpha1.dart';
import 'report_summary_group_preference_set_finding_response_migrationcenter_v1alpha1.dart';

/// Summary Findings for a specific Group.
class const ReportSummaryGroupFindingResponseMigrationcenterV1alpha1({
  /// Summary statistics for all the assets in this group.
  required final pulumi.Input<
    ReportSummaryAssetAggregateStatsResponseMigrationcenterV1alpha1
  >
  assetAggregateStats,

  /// Description for the Group.
  required final pulumi.Input<String> description,

  /// Display Name for the Group.
  required final pulumi.Input<String> displayName,

  /// This field is deprecated, do not rely on it having a value.
  required final pulumi.Input<String> overlappingAssetCount,

  /// Findings for each of the PreferenceSets for this group.
  required final pulumi.Input<
    List<ReportSummaryGroupPreferenceSetFindingResponseMigrationcenterV1alpha1>
  >
  preferenceSetFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetAggregateStats':
          pulumi.Input.mapInputValue<
            ReportSummaryAssetAggregateStatsResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(assetAggregateStats, (value) => value.toMap()),
      'description': description,
      'displayName': displayName,
      'overlappingAssetCount': overlappingAssetCount,
      'preferenceSetFindings':
          pulumi.Input.mapInputValue<
            List<
              ReportSummaryGroupPreferenceSetFindingResponseMigrationcenterV1alpha1
            >,
            List<Map<String, dynamic>>
          >(
            preferenceSetFindings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupPreferenceSetFindingResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetAggregateStats: pulumi.decodeObjectInput(
        map['assetAggregateStats'],
        ReportSummaryAssetAggregateStatsResponseMigrationcenterV1alpha1.fromMap,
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
          ReportSummaryGroupPreferenceSetFindingResponseMigrationcenterV1alpha1
              .fromMap,
        ),
      ),
    );
  }
}
