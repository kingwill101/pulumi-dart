// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_projects_get_project_service_get_project_service_args_doc}
/// Arguments for getProjectService.
/// {@endtemplate}
/// {@macro pulumi_projects_get_project_service_get_project_service_args_doc}
class const GetProjectServiceArgs({
  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the Google Platform project service.
  ///
  /// - - -
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
