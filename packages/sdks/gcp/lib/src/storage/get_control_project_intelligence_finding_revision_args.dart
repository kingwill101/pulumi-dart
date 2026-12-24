// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_control_project_intelligence_finding_revision_get_control_project_intelligence_finding_revision_args_doc}
/// Arguments for getControlProjectIntelligenceFindingRevision.
/// {@endtemplate}
/// {@macro pulumi_storage_get_control_project_intelligence_finding_revision_get_control_project_intelligence_finding_revision_args_doc}
class const GetControlProjectIntelligenceFindingRevisionArgs({
  /// The ID of the intelligence finding.
  required final pulumi.Input<String> findingId,

  /// The location of the intelligence finding. Currently default value is global and users cannot use for input for now.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID of the finding revision.
  required final pulumi.Input<String> revisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'findingId': findingId,
      'location': ?location,
      'project': ?project,
      'revisionId': revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      findingId: pulumi.decodeInput(map['findingId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      revisionId: pulumi.decodeInput(map['revisionId'], pulumi.decodeString),
    );
  }
}
