// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_revisions_revision_snapshot_throttled_requests_spike_top_bucket.dart';

class const GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotThrottledRequestsSpike({
  /// The percentage increase for this prefix.
  required final pulumi.Input<double> percentageIncrease,

  /// The number of throttled requests for this prefix.
  required final pulumi.Input<String> throttledRequests,

  /// The top buckets contributing to the spike. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotThrottledRequestsSpikeTopBucket
    >
  >
  topBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentageIncrease': percentageIncrease,
      'throttledRequests': throttledRequests,
      'topBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotThrottledRequestsSpikeTopBucket
            >,
            List<Map<String, dynamic>>
          >(
            topBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotThrottledRequestsSpikeTopBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentageIncrease: pulumi.decodeInput(
        map['percentageIncrease'],
        pulumi.decodeNumber,
      ),
      throttledRequests: pulumi.decodeInput(
        map['throttledRequests'],
        pulumi.decodeString,
      ),
      topBuckets: pulumi.decodeInput(
        map['topBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotThrottledRequestsSpikeTopBucket
              .fromMap,
        ),
      ),
    );
  }
}
