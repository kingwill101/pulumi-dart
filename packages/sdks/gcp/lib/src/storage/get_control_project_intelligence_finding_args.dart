// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_control_project_intelligence_finding_get_control_project_intelligence_finding_args_doc}
/// Arguments for getControlProjectIntelligenceFinding.
/// {@endtemplate}
/// {@macro pulumi_storage_get_control_project_intelligence_finding_get_control_project_intelligence_finding_args_doc}
class const GetControlProjectIntelligenceFindingArgs({
  /// The ID of the intelligence finding.
  required final pulumi.Input<String> findingId,

  /// The location of the intelligence finding. Currently default value is global and users cannot use for input for now.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'findingId': findingId,
      'location': ?location,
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
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
