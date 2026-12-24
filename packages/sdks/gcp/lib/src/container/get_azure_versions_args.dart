// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_container_get_azure_versions_get_azure_versions_args_doc}
/// Arguments for getAzureVersions.
/// {@endtemplate}
/// {@macro pulumi_container_get_azure_versions_get_azure_versions_args_doc}
class const GetAzureVersionsArgs({
  /// The location to list versions for.
  final pulumi.Input<String?>? location,

  /// ID of the project to list available cluster versions for. Should match the project the cluster will be deployed to.
  /// Defaults to the project that the provider is authenticated with.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': ?location, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
