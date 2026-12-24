// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_discovered_workload_workload_property.dart';
import 'get_discovered_workload_workload_reference.dart';

/// Result data returned by getDiscoveredWorkload.
class const GetDiscoveredWorkloadResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location that the underlying resource resides in.
  final String? location,

  /// Resource name of a Workload. Format: "projects/{host-project-id}/locations/{location}/applications/{application-id}/workloads/{workload-id}".
  final String? name,
  final String? project,

  /// Properties of an underlying compute resource that can comprise a Workload. Structure is documented below
  final List<GetDiscoveredWorkloadWorkloadProperty>? workloadProperties,

  /// Reference to an underlying networking resource that can comprise a Workload. Structure is documented below
  final List<GetDiscoveredWorkloadWorkloadReference>? workloadReferences,
  final String? workloadUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'workloadProperties': ?switch (workloadProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDiscoveredWorkloadWorkloadProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'workloadReferences': ?switch (workloadReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDiscoveredWorkloadWorkloadReference,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'workloadUri': ?workloadUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      workloadProperties: pulumi.decodeOptional(
        map['workloadProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDiscoveredWorkloadWorkloadProperty.fromMap,
        ),
      ),
      workloadReferences: pulumi.decodeOptional(
        map['workloadReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDiscoveredWorkloadWorkloadReference.fromMap,
        ),
      ),
      workloadUri: pulumi.decodeOptional(
        map['workloadUri'],
        pulumi.decodeString,
      ),
    );
  }
}
