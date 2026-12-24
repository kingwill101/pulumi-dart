// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_finding_revisions_revision_snapshot.dart';

class const GetControlProjectIntelligenceFindingRevisionsRevision({
  /// The time when the finding was created.
  required final pulumi.Input<String> createTime,

  /// The resource name of the finding.
  required final pulumi.Input<String> name,

  /// The snapshot of the finding at revision creation time. Structure is documented below.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceFindingRevisionsRevisionSnapshot>
  >
  snapshots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'name': name,
      'snapshots':
          pulumi.Input.mapInputValue<
            List<GetControlProjectIntelligenceFindingRevisionsRevisionSnapshot>,
            List<Map<String, dynamic>>
          >(
            snapshots,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingRevisionsRevisionSnapshot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      snapshots: pulumi.decodeInput(
        map['snapshots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingRevisionsRevisionSnapshot.fromMap,
        ),
      ),
    );
  }
}
