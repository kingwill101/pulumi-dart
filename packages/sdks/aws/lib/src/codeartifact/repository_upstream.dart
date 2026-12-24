// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryUpstream({
  /// The name of an upstream repository.
  required final pulumi.Input<String> repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'repositoryName': repositoryName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
