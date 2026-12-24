// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderRegistryAuth({
  /// Address of the registry
  required final pulumi.Input<String> address,

  /// Setting this to `true` will tell the provider that this registry does not need authentication. Due to the docker internals, the provider will use dummy credentials (see https://github.com/kreuzwerker/terraform-provider-docker/issues/470 for more information). Defaults to `false`.
  final pulumi.Input<bool?>? authDisabled,

  /// Path to docker json file for registry auth. Defaults to `~/.docker/config.json`. If `DOCKER_CONFIG` env variable is set, the value of `DOCKER_CONFIG` is used as the path. `DOCKER_CONFIG` can be set to a directory (as per Docker CLI) or a file path directly. `configFile` has precedence over all other options.
  final pulumi.Input<String?>? configFile,

  /// Plain content of the docker json file for registry auth. `configFileContent` has precedence over username/password.
  final pulumi.Input<String?>? configFileContent,

  /// Password for the registry. Defaults to `DOCKER_REGISTRY_PASS` env variable if set.
  final pulumi.Input<String?>? password,

  /// Username for the registry. Defaults to `DOCKER_REGISTRY_USER` env variable if set.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'authDisabled': ?authDisabled,
      'configFile': ?configFile,
      'configFileContent': ?configFileContent,
      'password': ?password,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      authDisabled: pulumi.decodeOptionalInput(
        map['authDisabled'],
        pulumi.decodeBool,
      ),
      configFile: pulumi.decodeOptionalInput(
        map['configFile'],
        pulumi.decodeString,
      ),
      configFileContent: pulumi.decodeOptionalInput(
        map['configFileContent'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
