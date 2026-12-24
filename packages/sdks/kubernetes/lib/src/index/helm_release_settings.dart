// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options to configure the Helm Release resource.
class const HelmReleaseSettings({
  /// The backend storage driver for Helm. Values are: configmap, secret, memory, sql.
  final pulumi.Input<String?>? driver,

  /// The path to the helm plugins directory.
  final pulumi.Input<String?>? pluginsPath,

  /// The path to the registry config file.
  final pulumi.Input<String?>? registryConfigPath,

  /// The path to the directory containing cached repository indexes.
  final pulumi.Input<String?>? repositoryCache,

  /// The path to the file containing repository names and URLs.
  final pulumi.Input<String?>? repositoryConfigPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'driver': ?driver,
      'pluginsPath': ?pluginsPath,
      'registryConfigPath': ?registryConfigPath,
      'repositoryCache': ?repositoryCache,
      'repositoryConfigPath': ?repositoryConfigPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
      pluginsPath: pulumi.decodeOptionalInput(
        map['pluginsPath'],
        pulumi.decodeString,
      ),
      registryConfigPath: pulumi.decodeOptionalInput(
        map['registryConfigPath'],
        pulumi.decodeString,
      ),
      repositoryCache: pulumi.decodeOptionalInput(
        map['repositoryCache'],
        pulumi.decodeString,
      ),
      repositoryConfigPath: pulumi.decodeOptionalInput(
        map['repositoryConfigPath'],
        pulumi.decodeString,
      ),
    );
  }
}
