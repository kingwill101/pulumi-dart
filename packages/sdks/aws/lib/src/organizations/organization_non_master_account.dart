// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationNonMasterAccount({
  /// ARN of the root.
  final pulumi.Input<String?>? arn,

  /// Email of the account.
  final pulumi.Input<String?>? email,

  /// Identifier of the root.
  final pulumi.Input<String?>? id,

  /// Method by which the account joined the organization.
  final pulumi.Input<String?>? joinedMethod,

  /// Date the account became a part of the organization.
  final pulumi.Input<String?>? joinedTimestamp,

  /// Name of the root.
  final pulumi.Input<String?>? name,

  /// State of the account.
  final pulumi.Input<String?>? state,

  /// Status of the policy type as it relates to the associated root.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'email': ?email,
      'id': ?id,
      'joinedMethod': ?joinedMethod,
      'joinedTimestamp': ?joinedTimestamp,
      'name': ?name,
      'state': ?state,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      joinedMethod: pulumi.decodeOptionalInput(
        map['joinedMethod'],
        pulumi.decodeString,
      ),
      joinedTimestamp: pulumi.decodeOptionalInput(
        map['joinedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
