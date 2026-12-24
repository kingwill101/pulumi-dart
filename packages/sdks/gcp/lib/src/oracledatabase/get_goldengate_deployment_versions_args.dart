// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracledatabase_get_goldengate_deployment_versions_get_goldengate_deployment_versions_args_doc}
/// Arguments for getGoldengateDeploymentVersions.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_get_goldengate_deployment_versions_get_goldengate_deployment_versions_args_doc}
class const GetGoldengateDeploymentVersionsArgs({
  /// The location of resource.
  required final pulumi.Input<String> location,

  /// The project to which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
