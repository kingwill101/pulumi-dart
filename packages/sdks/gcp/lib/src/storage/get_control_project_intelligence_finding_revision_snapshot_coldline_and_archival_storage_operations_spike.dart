// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_revision_snapshot_coldline_and_archival_storage_operations_spike_top_bucket.dart';

class const GetControlProjectIntelligenceFindingRevisionSnapshotColdlineAndArchivalStorageOperationsSpike({
  /// The percentage increase for this prefix.
  required final pulumi.Input<double> percentageIncrease,

  /// The top buckets contributing to the spike. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucket
    >
  >
  topBuckets,

  /// The total operations count for this prefix.
  required final pulumi.Input<String> totalOperationsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentageIncrease': percentageIncrease,
      'topBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucket
            >,
            List<Map<String, dynamic>>
          >(
            topBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalOperationsCount': totalOperationsCount,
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
          GetControlProjectIntelligenceFindingRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucket
              .fromMap,
        ),
      ),
      totalOperationsCount: pulumi.decodeInput(
        map['totalOperationsCount'],
        pulumi.decodeString,
      ),
    );
  }
}
