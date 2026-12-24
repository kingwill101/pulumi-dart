// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_findings_finding_storage_growth_above_trend_top_bucket_contribution_top_prefix.dart';

class const GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrendTopBucketContribution({
  /// A list of top prefixes contributing to the finding. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrendTopBucketContributionTopPrefix
    >
  >
  topPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'topPrefixes':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrendTopBucketContributionTopPrefix
            >,
            List<Map<String, dynamic>>
          >(
            topPrefixes,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrendTopBucketContributionTopPrefix,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topPrefixes: pulumi.decodeInput(
        map['topPrefixes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrendTopBucketContributionTopPrefix
              .fromMap,
        ),
      ),
    );
  }
}
