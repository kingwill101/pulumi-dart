// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_revisions_revision_snapshot_coldline_and_archival_storage_operations_spike.dart';
import 'get_control_project_intelligence_finding_revisions_revision_snapshot_cross_region_egress_spike.dart';
import 'get_control_project_intelligence_finding_revisions_revision_snapshot_observation_period.dart';
import 'get_control_project_intelligence_finding_revisions_revision_snapshot_storage_growth_above_trend.dart';
import 'get_control_project_intelligence_finding_revisions_revision_snapshot_throttled_requests_spike.dart';

class const GetControlProjectIntelligenceFindingRevisionsRevisionSnapshot({
  /// Google Cloud resource names that are relevant to the IntelligenceFinding. This list also includes the targetResource.
  required final pulumi.Input<List<String>> associatedResources,

  /// The category of the finding.
  required final pulumi.Input<String> category,

  /// A finding about a spike in Class A or Class B operations on Coldline or Archive Cloud Storage objects. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpike
    >
  >
  coldlineAndArchivalStorageOperationsSpikes,

  /// The time when the finding was created.
  required final pulumi.Input<String> createTime,

  /// A finding about a spike in cross-region egress from Cloud Storage. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotCrossRegionEgressSpike
    >
  >
  crossRegionEgressSpikes,

  /// A short description of the finding.
  required final pulumi.Input<String> description,

  /// The resource name of the finding.
  required final pulumi.Input<String> name,

  /// The time interval from which the underlying data generated this IntelligenceFinding was observed. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotObservationPeriod
    >
  >
  observationPeriods,

  /// The severity of the finding.
  required final pulumi.Input<String> severity,

  /// A finding about a spike in storage growth (bytes or object count) that is outside the normal historical trend. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotStorageGrowthAboveTrend
    >
  >
  storageGrowthAboveTrends,

  /// The fully qualified resource name of the resource that this IntelligenceFinding applies to.
  required final pulumi.Input<String> targetResource,

  /// A finding about a spike in throttled requests (429 errors) within a project. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotThrottledRequestsSpike
    >
  >
  throttledRequestsSpikes,

  /// The type of this finding.
  required final pulumi.Input<String> type,

  /// The time when the finding was last updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedResources': associatedResources,
      'category': category,
      'coldlineAndArchivalStorageOperationsSpikes':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpike
            >,
            List<Map<String, dynamic>>
          >(
            coldlineAndArchivalStorageOperationsSpikes,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpike,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': createTime,
      'crossRegionEgressSpikes':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotCrossRegionEgressSpike
            >,
            List<Map<String, dynamic>>
          >(
            crossRegionEgressSpikes,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotCrossRegionEgressSpike,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'name': name,
      'observationPeriods':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotObservationPeriod
            >,
            List<Map<String, dynamic>>
          >(
            observationPeriods,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotObservationPeriod,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'severity': severity,
      'storageGrowthAboveTrends':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotStorageGrowthAboveTrend
            >,
            List<Map<String, dynamic>>
          >(
            storageGrowthAboveTrends,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotStorageGrowthAboveTrend,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetResource': targetResource,
      'throttledRequestsSpikes':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotThrottledRequestsSpike
            >,
            List<Map<String, dynamic>>
          >(
            throttledRequestsSpikes,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotThrottledRequestsSpike,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedResources: pulumi.decodeInput(
        map['associatedResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      coldlineAndArchivalStorageOperationsSpikes: pulumi.decodeInput(
        map['coldlineAndArchivalStorageOperationsSpikes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpike
              .fromMap,
        ),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      crossRegionEgressSpikes: pulumi.decodeInput(
        map['crossRegionEgressSpikes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotCrossRegionEgressSpike
              .fromMap,
        ),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      observationPeriods: pulumi.decodeInput(
        map['observationPeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotObservationPeriod
              .fromMap,
        ),
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      storageGrowthAboveTrends: pulumi.decodeInput(
        map['storageGrowthAboveTrends'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotStorageGrowthAboveTrend
              .fromMap,
        ),
      ),
      targetResource: pulumi.decodeInput(
        map['targetResource'],
        pulumi.decodeString,
      ),
      throttledRequestsSpikes: pulumi.decodeInput(
        map['throttledRequestsSpikes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotThrottledRequestsSpike
              .fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
