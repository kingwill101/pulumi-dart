// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ContainerRegistryDockerCredentials resources.
class const ContainerRegistryDockerCredentialsState({
  /// The date and time the registry access token will expire.
  final pulumi.Input<String?>? credentialExpirationTime,

  /// Credentials for the container registry.
  final pulumi.Input<String?>? dockerCredentials,

  /// The amount of time to pass before the Docker credentials expire in seconds. Defaults to 1576800000, or roughly 50 years. Must be greater than 0 and less than 1576800000.
  final pulumi.Input<int?>? expirySeconds,

  /// The name of the container registry.
  final pulumi.Input<String?>? registryName,

  /// Allow for write access to the container registry. Defaults to false.
  final pulumi.Input<bool?>? write,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialExpirationTime': ?credentialExpirationTime,
      'dockerCredentials': ?dockerCredentials,
      'expirySeconds': ?expirySeconds,
      'registryName': ?registryName,
      'write': ?write,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialExpirationTime: pulumi.decodeOptionalInput(
        map['credentialExpirationTime'],
        pulumi.decodeString,
      ),
      dockerCredentials: pulumi.decodeOptionalInput(
        map['dockerCredentials'],
        pulumi.decodeString,
      ),
      expirySeconds: pulumi.decodeOptionalInput(
        map['expirySeconds'],
        pulumi.decodeInt,
      ),
      registryName: pulumi.decodeOptionalInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      write: pulumi.decodeOptionalInput(map['write'], pulumi.decodeBool),
    );
  }
}
