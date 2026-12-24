// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_control_project_intelligence_findings_get_control_project_intelligence_findings_args_doc}
/// Arguments for getControlProjectIntelligenceFindings.
/// {@endtemplate}
/// {@macro pulumi_storage_get_control_project_intelligence_findings_get_control_project_intelligence_findings_args_doc}
class const GetControlProjectIntelligenceFindingsArgs({
  /// The filter expression to apply. Supports filtering by type and associated_resources.
  final pulumi.Input<String?>? filter,

  /// The location of the intelligence findings. Currently default value is global and users cannot use for input for now.
  final pulumi.Input<String?>? location,

  /// The maximum number of IntelligenceFinding resources to return. The maximum value is 100; values greater than 100 become 100. The default value is 100.
  final pulumi.Input<int?>? pageSize,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'location': ?location,
      'pageSize': ?pageSize,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      pageSize: pulumi.decodeOptionalInput(map['pageSize'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
