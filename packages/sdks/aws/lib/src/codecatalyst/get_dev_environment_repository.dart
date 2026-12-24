// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDevEnvironmentRepository({
  required final pulumi.Input<String> branchName,
  required final pulumi.Input<String> repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': branchName,
      'repositoryName': repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
