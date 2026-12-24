// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryAssociationRepositoryGithubEnterpriseServer({
  /// ARN of an AWS CodeStar Connections connection.
  required final pulumi.Input<String> connectionArn,

  /// The name of the third party source repository.
  required final pulumi.Input<String> name,

  /// The username for the account that owns the repository.
  required final pulumi.Input<String> owner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionArn': connectionArn,
      'name': name,
      'owner': owner,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionArn: pulumi.decodeInput(
        map['connectionArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
    );
  }
}
