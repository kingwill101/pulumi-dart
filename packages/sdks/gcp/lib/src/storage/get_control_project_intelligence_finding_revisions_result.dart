// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_revisions_revision.dart';

/// Result data returned by getControlProjectIntelligenceFindingRevisions.
class const GetControlProjectIntelligenceFindingRevisionsResult({
  final String? findingId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final int? pageSize,
  final String? project,

  /// The list of intelligence finding revisions. Structure is documented below.
  final List<GetControlProjectIntelligenceFindingRevisionsRevision>? revisions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'findingId': ?findingId,
      'id': ?id,
      'location': ?location,
      'pageSize': ?pageSize,
      'project': ?project,
      'revisions': ?switch (revisions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceFindingRevisionsRevision,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      findingId: pulumi.decodeOptional(map['findingId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      pageSize: pulumi.decodeOptional(map['pageSize'], pulumi.decodeInt),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      revisions: pulumi.decodeOptional(
        map['revisions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevision.fromMap,
        ),
      ),
    );
  }
}
