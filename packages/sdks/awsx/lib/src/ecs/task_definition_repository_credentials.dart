// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskDefinitionRepositoryCredentials({
  final pulumi.Input<String?>? credentialsParameter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'credentialsParameter': ?credentialsParameter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsParameter: pulumi.decodeOptionalInput(
        map['credentialsParameter'],
        pulumi.decodeString,
      ),
    );
  }
}
