// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'archive_package_source_properties.dart';

/// {@template pulumi_containerregistry_archife_args_doc}
/// The set of arguments for Archife.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_archife_args_doc}
class const ArchifeArgs({
  /// The name of the archive resource.
  final pulumi.Input<String?>? archiveName,

  /// The package source of the archive.
  final pulumi.Input<ArchivePackageSourceProperties?>? packageSource,

  /// The type of the package resource.
  required final pulumi.Input<String> packageType,

  /// The published version of the archive.
  final pulumi.Input<String?>? publishedVersion,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,
  final pulumi.Input<String?>? repositoryEndpointPrefix,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveName': ?archiveName,
      'packageSource':
          ?pulumi.Input.mapOptionalInputValue<
            ArchivePackageSourceProperties,
            Map<String, dynamic>
          >(packageSource, (value) => value.toMap()),
      'packageType': packageType,
      'publishedVersion': ?publishedVersion,
      'registryName': registryName,
      'repositoryEndpointPrefix': ?repositoryEndpointPrefix,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveName: pulumi.decodeOptionalInput(
        map['archiveName'],
        pulumi.decodeString,
      ),
      packageSource: pulumi.decodeOptionalObjectInput(
        map['packageSource'],
        ArchivePackageSourceProperties.fromMap,
      ),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      publishedVersion: pulumi.decodeOptionalInput(
        map['publishedVersion'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      repositoryEndpointPrefix: pulumi.decodeOptionalInput(
        map['repositoryEndpointPrefix'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
