// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_container_get_attached_install_manifest_get_attached_install_manifest_args_doc}
/// Arguments for getAttachedInstallManifest.
/// {@endtemplate}
/// {@macro pulumi_container_get_attached_install_manifest_get_attached_install_manifest_args_doc}
class const GetAttachedInstallManifestArgs({
  /// The name that will be used when creating the attached cluster resource.
  required final pulumi.Input<String> clusterId,

  /// The location to list versions for.
  required final pulumi.Input<String> location,

  /// The platform version for the cluster. A list of valid values can be retrieved using the `gcp.container.getAttachedVersions` data source.
  required final pulumi.Input<String> platformVersion,

  /// ID of the project to list available platform versions for. Should match the project the cluster will be deployed to.
  /// Defaults to the project that the provider is authenticated with.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'location': location,
      'platformVersion': platformVersion,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      platformVersion: pulumi.decodeInput(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
