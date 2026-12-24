// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationNonMasterAccount({
  /// ARN of the root.
  required final pulumi.Input<String> arn,

  /// Email of the account.
  required final pulumi.Input<String> email,

  /// Identifier of the root.
  required final pulumi.Input<String> id,

  /// Method by which the account joined the organization.
  required final pulumi.Input<String> joinedMethod,

  /// Date the account became a part of the organization.
  required final pulumi.Input<String> joinedTimestamp,

  /// Name of the root.
  required final pulumi.Input<String> name,

  /// State of the account.
  required final pulumi.Input<String> state,

  /// Status of the policy type as it relates to the associated root.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'email': email,
      'id': id,
      'joinedMethod': joinedMethod,
      'joinedTimestamp': joinedTimestamp,
      'name': name,
      'state': state,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      joinedMethod: pulumi.decodeInput(
        map['joinedMethod'],
        pulumi.decodeString,
      ),
      joinedTimestamp: pulumi.decodeInput(
        map['joinedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
