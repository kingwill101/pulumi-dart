// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryRemoteRepositoryConfigAptRepositoryPublicRepository({
  /// A common public repository base for Yum.
  /// Possible values are: `CENTOS`, `CENTOS_DEBUG`, `CENTOS_VAULT`, `CENTOS_STREAM`, `ROCKY`, `EPEL`.
  required final pulumi.Input<String> repositoryBase,

  /// Specific repository from the base, e.g. `"pub/rocky/9/BaseOS/x86_64/os"`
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
