// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_control_project_intelligence_finding_revisions_get_control_project_intelligence_finding_revisions_args_doc}
/// Arguments for getControlProjectIntelligenceFindingRevisions.
/// {@endtemplate}
/// {@macro pulumi_storage_get_control_project_intelligence_finding_revisions_get_control_project_intelligence_finding_revisions_args_doc}
class const GetControlProjectIntelligenceFindingRevisionsArgs({
  /// The ID of the intelligence finding.
  required final pulumi.Input<String> findingId,

  /// The location of the intelligence finding. Currently default value is global and users cannot use for input for now.
  final pulumi.Input<String?>? location,

  /// The maximum number of IntelligenceFindingRevision resources to return.
  final pulumi.Input<int?>? pageSize,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'findingId': findingId,
      'location': ?location,
      'pageSize': ?pageSize,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      findingId: pulumi.decodeInput(map['findingId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      pageSize: pulumi.decodeOptionalInput(map['pageSize'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
