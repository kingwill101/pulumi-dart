// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SourceControlSlotGithubActionConfigurationContainerConfiguration({
  /// The image name for the build. Changing this forces a new resource to be created.
  required final pulumi.Input<String> imageName,

  /// The password used to upload the image to the container registry. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? registryPassword,

  /// The server URL for the container registry where the build will be hosted. Changing this forces a new resource to be created.
  required final pulumi.Input<String> registryUrl,

  /// The username used to upload the image to the container registry. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? registryUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': imageName,
      'registryPassword': ?registryPassword,
      'registryUrl': registryUrl,
      'registryUsername': ?registryUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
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
