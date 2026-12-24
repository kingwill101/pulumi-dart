// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_group_finding_asset_aggregate_stat.dart';
import 'report_summary_group_finding_preference_set_finding.dart';

class const ReportSummaryGroupFinding({
  /// (Output)
  /// Aggregate statistics for a collection of assets.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryGroupFindingAssetAggregateStat>?>?
  assetAggregateStats,

  /// Free-text description.
  final pulumi.Input<String?>? description,

  /// User-friendly display name. Maximum length is 63 characters.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// This field is deprecated, do not rely on it having a value.
  final pulumi.Input<String?>? overlappingAssetCount,

  /// (Output)
  /// Findings for each of the PreferenceSets for this group.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryGroupFindingPreferenceSetFinding>?>?
  preferenceSetFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetAggregateStats':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryGroupFindingAssetAggregateStat>,
            List<Map<String, dynamic>>
          >(
            assetAggregateStats,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingAssetAggregateStat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'displayName': ?displayName,
      'overlappingAssetCount': ?overlappingAssetCount,
      'preferenceSetFindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryGroupFindingPreferenceSetFinding>,
            List<Map<String, dynamic>>
          >(
            preferenceSetFindings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingPreferenceSetFinding,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetAggregateStats: pulumi.decodeOptionalInput(
        map['assetAggregateStats'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingAssetAggregateStat.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      overlappingAssetCount: pulumi.decodeOptionalInput(
        map['overlappingAssetCount'],
        pulumi.decodeString,
      ),
      preferenceSetFindings: pulumi.decodeOptionalInput(
        map['preferenceSetFindings'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingPreferenceSetFinding.fromMap,
        ),
      ),
    );
  }
}
