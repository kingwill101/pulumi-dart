// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentPropertiesResponse({
  /// Helm chart directory path in repository.
  final pulumi.Input<String?>? helmChartPath,

  /// Helm Values.yaml file location in repository.
  final pulumi.Input<String?>? helmValues,
  final pulumi.Input<List<String>?>? kubeManifestLocations,

  /// Determines the type of manifests within the repository.
  final pulumi.Input<String?>? manifestType,

  /// Manifest override values.
  final pulumi.Input<Map<String, String>?>? overrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'helmChartPath': ?helmChartPath,
      'helmValues': ?helmValues,
      'kubeManifestLocations': ?kubeManifestLocations,
      'manifestType': ?manifestType,
      'overrides': ?overrides,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      helmChartPath: pulumi.decodeOptionalInput(
        map['helmChartPath'],
        pulumi.decodeString,
      ),
      helmValues: pulumi.decodeOptionalInput(
        map['helmValues'],
        pulumi.decodeString,
      ),
      kubeManifestLocations: pulumi.decodeOptionalInput(
        map['kubeManifestLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      manifestType: pulumi.decodeOptionalInput(
        map['manifestType'],
        pulumi.decodeString,
      ),
      overrides: pulumi.decodeOptionalInput(
        map['overrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
