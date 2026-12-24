// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLinuxFunctionAppSiteConfigApplicationStackDocker({
  /// The name of the Docker image used.
  required final pulumi.Input<String> imageName,

  /// The image tag of the image used.
  required final pulumi.Input<String> imageTag,

  /// The password for the account to use to connect to the registry.
  required final pulumi.Input<String> registryPassword,

  /// The URL of the docker registry.
  required final pulumi.Input<String> registryUrl,

  /// The username used for connections to the registry.
  required final pulumi.Input<String> registryUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': imageName,
      'imageTag': imageTag,
      'registryPassword': registryPassword,
      'registryUrl': registryUrl,
      'registryUsername': registryUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      imageTag: pulumi.decodeInput(map['imageTag'], pulumi.decodeString),
      registryPassword: pulumi.decodeInput(
        map['registryPassword'],
        pulumi.decodeString,
      ),
      registryUrl: pulumi.decodeInput(map['registryUrl'], pulumi.decodeString),
      registryUsername: pulumi.decodeInput(
        map['registryUsername'],
        pulumi.decodeString,
      ),
    );
  }
}
