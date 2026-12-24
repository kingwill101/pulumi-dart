// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_revisions_revision_snapshot_cross_region_egress_spike_top_bucket.dart';

class const GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotCrossRegionEgressSpike({
  /// The percentage increase for this prefix.
  required final pulumi.Input<double> percentageIncrease,

  /// The top buckets contributing to the spike. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotCrossRegionEgressSpikeTopBucket
    >
  >
  topBuckets,

  /// The total egress bytes for this prefix.
  required final pulumi.Input<String> totalEgressBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentageIncrease': percentageIncrease,
      'topBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotCrossRegionEgressSpikeTopBucket
            >,
            List<Map<String, dynamic>>
          >(
            topBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotCrossRegionEgressSpikeTopBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalEgressBytes': totalEgressBytes,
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
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotCrossRegionEgressSpikeTopBucket
              .fromMap,
        ),
      ),
      totalEgressBytes: pulumi.decodeInput(
        map['totalEgressBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
