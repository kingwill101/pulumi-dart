// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_findings_finding_storage_growth_above_trend_top_bucket.dart';

class const GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrend({
  /// The percentage increase for this prefix.
  required final pulumi.Input<double> percentageIncrease,

  /// The top buckets contributing to the spike. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrendTopBucket
    >
  >
  topBuckets,

  /// The total storage growth in bytes for this bucket.
  required final pulumi.Input<String> totalStorageGrowthBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentageIncrease': percentageIncrease,
      'topBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrendTopBucket
            >,
            List<Map<String, dynamic>>
          >(
            topBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrendTopBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalStorageGrowthBytes': totalStorageGrowthBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentageIncrease: pulumi.decodeInput(
        map['percentageIncrease'],
        pulumi.decodeNumber,
      ),
      topBuckets: pulumi.decodeInput(
        map['topBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrendTopBucket
              .fromMap,
        ),
      ),
      totalStorageGrowthBytes: pulumi.decodeInput(
        map['totalStorageGrowthBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
