// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Publicly available Apt repositories constructed from a common repository base and a custom repository path.
class const GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepositoryResponse({
  /// A common public repository base for Apt.
  required final pulumi.Input<String> repositoryBase,

  /// A custom field to define a path to a specific repository from the base.
  required final pulumi.Input<String> repositoryPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repositoryBase': repositoryBase,
      'repositoryPath': repositoryPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositoryBase: pulumi.decodeInput(
        map['repositoryBase'],
        pulumi.decodeString,
      ),
      repositoryPath: pulumi.decodeInput(
        map['repositoryPath'],
        pulumi.decodeString,
      ),
    );
  }
}
