// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_storage_growth_above_trend_top_bucket.dart';

class const GetControlProjectIntelligenceFindingStorageGrowthAboveTrend({
  /// The percentage increase for this prefix.
  required final pulumi.Input<double> percentageIncrease,

  /// The top buckets contributing to the spike. Structure is documented below.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceFindingStorageGrowthAboveTrendTopBucket>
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
              GetControlProjectIntelligenceFindingStorageGrowthAboveTrendTopBucket
            >,
            List<Map<String, dynamic>>
          >(
            topBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingStorageGrowthAboveTrendTopBucket,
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
          GetControlProjectIntelligenceFindingStorageGrowthAboveTrendTopBucket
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
