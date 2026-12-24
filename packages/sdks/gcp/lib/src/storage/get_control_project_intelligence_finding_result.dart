// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_coldline_and_archival_storage_operations_spike.dart';
import 'get_control_project_intelligence_finding_cross_region_egress_spike.dart';
import 'get_control_project_intelligence_finding_observation_period.dart';
import 'get_control_project_intelligence_finding_storage_growth_above_trend.dart';
import 'get_control_project_intelligence_finding_throttled_requests_spike.dart';

/// Result data returned by getControlProjectIntelligenceFinding.
class const GetControlProjectIntelligenceFindingResult({
  /// Google Cloud resource names that are relevant to the IntelligenceFinding. This list also includes the targetResource.
  final List<String>? associatedResources,

  /// The category of the finding.
  final String? category,

  /// A finding about a spike in Class A or Class B operations on Coldline or Archive Cloud Storage objects. Structure is documented below.
  final List<
    GetControlProjectIntelligenceFindingColdlineAndArchivalStorageOperationsSpike
  >?
  coldlineAndArchivalStorageOperationsSpikes,

  /// The time when the finding was created.
  final String? createTime,

  /// A finding about a spike in cross-region egress from Cloud Storage. Structure is documented below.
  final List<GetControlProjectIntelligenceFindingCrossRegionEgressSpike>?
  crossRegionEgressSpikes,

  /// A short description of the finding.
  final String? description,
  final String? findingId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// The resource name of the finding.
  final String? name,

  /// The time interval from which the underlying data generated this IntelligenceFinding was observed. Structure is documented below.
  final List<GetControlProjectIntelligenceFindingObservationPeriod>?
  observationPeriods,
  final String? project,

  /// The severity of the finding.
  final String? severity,

  /// A finding about a spike in storage growth (bytes or object count) that is outside the normal historical trend. Structure is documented below.
  final List<GetControlProjectIntelligenceFindingStorageGrowthAboveTrend>?
  storageGrowthAboveTrends,

  /// The fully qualified resource name of the resource that this IntelligenceFinding applies to.
  final String? targetResource,

  /// A finding about a spike in throttled requests (429 errors) within a project. Structure is documented below.
  final List<GetControlProjectIntelligenceFindingThrottledRequestsSpike>?
  throttledRequestsSpikes,

  /// The type of this finding.
  final String? type,

  /// The time when the finding was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedResources': ?associatedResources,
      'category': ?category,
      'coldlineAndArchivalStorageOperationsSpikes':
          ?switch (coldlineAndArchivalStorageOperationsSpikes) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetControlProjectIntelligenceFindingColdlineAndArchivalStorageOperationsSpike,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'createTime': ?createTime,
      'crossRegionEgressSpikes': ?switch (crossRegionEgressSpikes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceFindingCrossRegionEgressSpike,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'findingId': ?findingId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'observationPeriods': ?switch (observationPeriods) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceFindingObservationPeriod,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'severity': ?severity,
      'storageGrowthAboveTrends': ?switch (storageGrowthAboveTrends) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceFindingStorageGrowthAboveTrend,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'targetResource': ?targetResource,
      'throttledRequestsSpikes': ?switch (throttledRequestsSpikes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceFindingThrottledRequestsSpike,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedResources: pulumi.decodeOptional(
        map['associatedResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      coldlineAndArchivalStorageOperationsSpikes: pulumi.decodeOptional(
        map['coldlineAndArchivalStorageOperationsSpikes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingColdlineAndArchivalStorageOperationsSpike
              .fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      crossRegionEgressSpikes: pulumi.decodeOptional(
        map['crossRegionEgressSpikes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingCrossRegionEgressSpike.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      findingId: pulumi.decodeOptional(map['findingId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      observationPeriods: pulumi.decodeOptional(
        map['observationPeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingObservationPeriod.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeString),
      storageGrowthAboveTrends: pulumi.decodeOptional(
        map['storageGrowthAboveTrends'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingStorageGrowthAboveTrend.fromMap,
        ),
      ),
      targetResource: pulumi.decodeOptional(
        map['targetResource'],
        pulumi.decodeString,
      ),
      throttledRequestsSpikes: pulumi.decodeOptional(
        map['throttledRequestsSpikes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingThrottledRequestsSpike.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
