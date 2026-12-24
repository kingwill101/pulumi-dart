// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_revision_snapshot.dart';

/// Result data returned by getControlProjectIntelligenceFindingRevision.
class const GetControlProjectIntelligenceFindingRevisionResult({
  /// The time when the finding was created.
  final String? createTime,
  final String? findingId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// The resource name of the finding.
  final String? name,
  final String? project,
  final String? revisionId,

  /// The snapshot of the finding at revision creation time. Structure is documented below.
  final List<GetControlProjectIntelligenceFindingRevisionSnapshot>? snapshots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'findingId': ?findingId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'revisionId': ?revisionId,
      'snapshots': ?switch (snapshots) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceFindingRevisionSnapshot,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      findingId: pulumi.decodeOptional(map['findingId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      revisionId: pulumi.decodeOptional(map['revisionId'], pulumi.decodeString),
      snapshots: pulumi.decodeOptional(
        map['snapshots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionSnapshot.fromMap,
        ),
      ),
    );
  }
}
