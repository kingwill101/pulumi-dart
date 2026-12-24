// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDelegatedAdministratorsDelegatedAdministrator({
  /// ARN of the delegated administrator's account.
  required final pulumi.Input<String> arn,

  /// Date when the account was made a delegated administrator.
  required final pulumi.Input<String> delegationEnabledDate,

  /// Email address that is associated with the delegated administrator's AWS account.
  required final pulumi.Input<String> email,

  /// Unique identifier (ID) of the delegated administrator's account.
  required final pulumi.Input<String> id,

  /// Method by which the delegated administrator's account joined the organization.
  required final pulumi.Input<String> joinedMethod,

  /// Date when the delegated administrator's account became a part of the organization.
  required final pulumi.Input<String> joinedTimestamp,

  /// Friendly name of the delegated administrator's account.
  required final pulumi.Input<String> name,

  /// Status of the delegated administrator's account in the organization.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'delegationEnabledDate': delegationEnabledDate,
      'email': email,
      'id': id,
      'joinedMethod': joinedMethod,
      'joinedTimestamp': joinedTimestamp,
      'name': name,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      delegationEnabledDate: pulumi.decodeInput(
        map['delegationEnabledDate'],
        pulumi.decodeString,
      ),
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
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
