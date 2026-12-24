// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinuxFunctionAppSlotSiteConfigApplicationStackDocker({
  /// The name of the Docker image to use.
  required final pulumi.Input<String> imageName,

  /// The image tag of the image to use.
  required final pulumi.Input<String> imageTag,

  /// The password for the account to use to connect to the registry.
  ///
  /// &gt; **Note:** This value is required if `containerRegistryUseManagedIdentity` is not set to `true`.
  final pulumi.Input<String?>? registryPassword,

  /// The URL of the docker registry.
  required final pulumi.Input<String> registryUrl,

  /// The username to use for connections to the registry.
  ///
  /// &gt; **Note:** This value is required if `containerRegistryUseManagedIdentity` is not set to `true`.
  final pulumi.Input<String?>? registryUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': imageName,
      'imageTag': imageTag,
      'registryPassword': ?registryPassword,
      'registryUrl': registryUrl,
      'registryUsername': ?registryUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      imageTag: pulumi.decodeInput(map['imageTag'], pulumi.decodeString),
      registryPassword: pulumi.decodeOptionalInput(
        map['registryPassword'],
        pulumi.decodeString,
      ),
      registryUrl: pulumi.decodeInput(map['registryUrl'], pulumi.decodeString),
      registryUsername: pulumi.decodeOptionalInput(
        map['registryUsername'],
        pulumi.decodeString,
      ),
    );
  }
}
