// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleAppVersionDeploymentCloudBuildOptions({
  /// Path to the yaml file used in deployment, used to determine runtime configuration details.
  required final pulumi.Input<String> appYamlPath,

  /// The Cloud Build timeout used as part of any dependent builds performed by version creation. Defaults to 10 minutes.
  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? cloudBuildTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appYamlPath': appYamlPath,
      'cloudBuildTimeout': ?cloudBuildTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appYamlPath: pulumi.decodeInput(map['appYamlPath'], pulumi.decodeString),
      cloudBuildTimeout: pulumi.decodeOptionalInput(
        map['cloudBuildTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
