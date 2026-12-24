// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_revisions_revision_snapshot_coldline_and_archival_storage_operations_spike_top_bucket_contribution.dart';
import 'get_control_project_intelligence_finding_revisions_revision_snapshot_coldline_and_archival_storage_operations_spike_top_bucket_error.dart';

class const GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucket({
  /// The resource name of the bucket.
  required final pulumi.Input<String> bucket,

  /// The breakdown of prefixes contributing to the spike. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucketContribution
    >
  >
  contributions,

  /// Error details if the bucket details cannot be retrieved. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucketError
    >
  >
  errors,

  /// The percentage increase for this prefix.
  required final pulumi.Input<double> percentageIncrease,

  /// The number of throttled requests for this prefix.
  required final pulumi.Input<String> throttledRequests,

  /// The total egress bytes for this prefix.
  required final pulumi.Input<String> totalEgressBytes,

  /// The total operations count for this prefix.
  required final pulumi.Input<String> totalOperationsCount,

  /// The total storage growth in bytes for this bucket.
  required final pulumi.Input<String> totalStorageGrowthBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'contributions':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucketContribution
            >,
            List<Map<String, dynamic>>
          >(
            contributions,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucketContribution,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'errors':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucketError
            >,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucketError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'percentageIncrease': percentageIncrease,
      'throttledRequests': throttledRequests,
      'totalEgressBytes': totalEgressBytes,
      'totalOperationsCount': totalOperationsCount,
      'totalStorageGrowthBytes': totalStorageGrowthBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      contributions: pulumi.decodeInput(
        map['contributions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucketContribution
              .fromMap,
        ),
      ),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucketError
              .fromMap,
        ),
      ),
      percentageIncrease: pulumi.decodeInput(
        map['percentageIncrease'],
        pulumi.decodeNumber,
      ),
      throttledRequests: pulumi.decodeInput(
        map['throttledRequests'],
        pulumi.decodeString,
      ),
      totalEgressBytes: pulumi.decodeInput(
        map['totalEgressBytes'],
        pulumi.decodeString,
      ),
      totalOperationsCount: pulumi.decodeInput(
        map['totalOperationsCount'],
        pulumi.decodeString,
      ),
      totalStorageGrowthBytes: pulumi.decodeInput(
        map['totalStorageGrowthBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
