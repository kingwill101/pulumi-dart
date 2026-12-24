// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_archive_version_args_doc}
/// Arguments for getArchiveVersion.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_archive_version_args_doc}
class const GetArchiveVersionArgs({
  /// The name of the archive resource.
  required final pulumi.Input<String> archiveName,

  /// The name of the archive version resource.
  required final pulumi.Input<String> archiveVersionName,

  /// The type of the package resource.
  required final pulumi.Input<String> packageType,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveName': archiveName,
      'archiveVersionName': archiveVersionName,
      'packageType': packageType,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveName: pulumi.decodeInput(map['archiveName'], pulumi.decodeString),
      archiveVersionName: pulumi.decodeInput(
        map['archiveVersionName'],
        pulumi.decodeString,
      ),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
