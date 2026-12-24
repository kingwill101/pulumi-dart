// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_findings_finding_coldline_and_archival_storage_operations_spike.dart';
import 'get_control_project_intelligence_findings_finding_cross_region_egress_spike.dart';
import 'get_control_project_intelligence_findings_finding_observation_period.dart';
import 'get_control_project_intelligence_findings_finding_storage_growth_above_trend.dart';
import 'get_control_project_intelligence_findings_finding_throttled_requests_spike.dart';

class const GetControlProjectIntelligenceFindingsFinding({
  /// Resources associated with the finding.
  required final pulumi.Input<List<String>> associatedResources,

  /// The category of the finding.
  required final pulumi.Input<String> category,

  /// A finding about a spike in Class A or Class B operations on Coldline or Archive Cloud Storage objects. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingsFindingColdlineAndArchivalStorageOperationsSpike
    >
  >
  coldlineAndArchivalStorageOperationsSpikes,

  /// The time at which the finding was created.
  required final pulumi.Input<String> createTime,

  /// A finding about a spike in cross-region egress from Cloud Storage. Structure is documented below.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceFindingsFindingCrossRegionEgressSpike>
  >
  crossRegionEgressSpikes,

  /// A description of the finding.
  required final pulumi.Input<String> description,

  /// The resource name of the finding.
  required final pulumi.Input<String> name,

  /// The observation period of the finding. Structure is documented below.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceFindingsFindingObservationPeriod>
  >
  observationPeriods,

  /// The severity of the finding.
  required final pulumi.Input<String> severity,

  /// A finding about a spike in storage growth (bytes or object count) that is outside the normal historical trend. Structure is documented below.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrend>
  >
  storageGrowthAboveTrends,

  /// The resource that the finding is about.
  required final pulumi.Input<String> targetResource,

  /// A finding about a spike in throttled requests (429 errors) within a project. Structure is documented below.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceFindingsFindingThrottledRequestsSpike>
  >
  throttledRequestsSpikes,

  /// The type of the finding.
  required final pulumi.Input<String> type,

  /// The time at which the finding was last updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedResources': associatedResources,
      'category': category,
      'coldlineAndArchivalStorageOperationsSpikes':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingsFindingColdlineAndArchivalStorageOperationsSpike
            >,
            List<Map<String, dynamic>>
          >(
            coldlineAndArchivalStorageOperationsSpikes,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingsFindingColdlineAndArchivalStorageOperationsSpike,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': createTime,
      'crossRegionEgressSpikes':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingsFindingCrossRegionEgressSpike
            >,
            List<Map<String, dynamic>>
          >(
            crossRegionEgressSpikes,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingsFindingCrossRegionEgressSpike,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'name': name,
      'observationPeriods':
          pulumi.Input.mapInputValue<
            List<GetControlProjectIntelligenceFindingsFindingObservationPeriod>,
            List<Map<String, dynamic>>
          >(
            observationPeriods,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingsFindingObservationPeriod,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'severity': severity,
      'storageGrowthAboveTrends':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrend
            >,
            List<Map<String, dynamic>>
          >(
            storageGrowthAboveTrends,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrend,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetResource': targetResource,
      'throttledRequestsSpikes':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingsFindingThrottledRequestsSpike
            >,
            List<Map<String, dynamic>>
          >(
            throttledRequestsSpikes,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingsFindingThrottledRequestsSpike,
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
          GetControlProjectIntelligenceFindingsFindingColdlineAndArchivalStorageOperationsSpike
              .fromMap,
        ),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      crossRegionEgressSpikes: pulumi.decodeInput(
        map['crossRegionEgressSpikes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingsFindingCrossRegionEgressSpike
              .fromMap,
        ),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      observationPeriods: pulumi.decodeInput(
        map['observationPeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingsFindingObservationPeriod.fromMap,
        ),
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      storageGrowthAboveTrends: pulumi.decodeInput(
        map['storageGrowthAboveTrends'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingsFindingStorageGrowthAboveTrend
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
          GetControlProjectIntelligenceFindingsFindingThrottledRequestsSpike
              .fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
