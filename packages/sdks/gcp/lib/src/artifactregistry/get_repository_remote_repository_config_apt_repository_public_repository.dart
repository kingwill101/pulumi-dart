// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoryRemoteRepositoryConfigAptRepositoryPublicRepository({
  /// A common public repository base for Apt, e.g. '"debian/dists/stable"' Possible values: ["DEBIAN", "UBUNTU", "DEBIAN_SNAPSHOT"]
  required final pulumi.Input<String> repositoryBase,

  /// Specific repository from the base.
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
