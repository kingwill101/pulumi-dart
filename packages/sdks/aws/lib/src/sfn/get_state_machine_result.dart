// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStateMachine.
class const GetStateMachineResult({
  /// Set to the ARN of the state function.
  final String? arn,

  /// Date the state machine was created.
  final String? creationDate,

  /// Set to the state machine definition.
  final String? definition,
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// The revision identifier for the state machine.
  final String? revisionId,

  /// Set to the roleArn used by the state function.
  final String? roleArn,

  /// Set to the current status of the state machine.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationDate': ?creationDate,
      'definition': ?definition,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'revisionId': ?revisionId,
      'roleArn': ?roleArn,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      definition: pulumi.decodeOptional(map['definition'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      revisionId: pulumi.decodeOptional(map['revisionId'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
