// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Solution builder extension (SBE) package and manifest information for the solution builder extension staged for AzureStackHCI cluster deployment.
class const SbeDeploymentInfoResponse({
  /// SBE family name.
  final pulumi.Input<String?>? family,

  /// SBE manifest publisher.
  final pulumi.Input<String?>? publisher,

  /// SBE Manifest Creation Date.
  final pulumi.Input<String?>? sbeManifestCreationDate,

  /// SBE Manifest Source.
  final pulumi.Input<String?>? sbeManifestSource,

  /// SBE package version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'family': ?family,
      'publisher': ?publisher,
      'sbeManifestCreationDate': ?sbeManifestCreationDate,
      'sbeManifestSource': ?sbeManifestSource,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      sbeManifestCreationDate: pulumi.decodeOptionalInput(
        map['sbeManifestCreationDate'],
        pulumi.decodeString,
      ),
      sbeManifestSource: pulumi.decodeOptionalInput(
        map['sbeManifestSource'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
