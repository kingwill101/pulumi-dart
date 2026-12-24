// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Helm artifact profile.
class const HelmArtifactProfileResponse({
  /// Helm package name.
  final pulumi.Input<String?>? helmPackageName,

  /// Helm package version range.
  final pulumi.Input<String?>? helmPackageVersionRange,

  /// The image pull secrets values path list.
  final pulumi.Input<List<String>?>? imagePullSecretsValuesPaths,

  /// The registry values path list.
  final pulumi.Input<List<String>?>? registryValuesPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'helmPackageName': ?helmPackageName,
      'helmPackageVersionRange': ?helmPackageVersionRange,
      'imagePullSecretsValuesPaths': ?imagePullSecretsValuesPaths,
      'registryValuesPaths': ?registryValuesPaths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      helmPackageName: pulumi.decodeOptionalInput(
        map['helmPackageName'],
        pulumi.decodeString,
      ),
      helmPackageVersionRange: pulumi.decodeOptionalInput(
        map['helmPackageVersionRange'],
        pulumi.decodeString,
      ),
      imagePullSecretsValuesPaths: pulumi.decodeOptionalInput(
        map['imagePullSecretsValuesPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      registryValuesPaths: pulumi.decodeOptionalInput(
        map['registryValuesPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
