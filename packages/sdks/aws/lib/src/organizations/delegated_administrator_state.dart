// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DelegatedAdministrator resources.
class const DelegatedAdministratorState({
  /// Account ID number of the member account in the organization to register as a delegated administrator.
  final pulumi.Input<String?>? accountId,

  /// ARN of the delegated administrator's account.
  final pulumi.Input<String?>? arn,

  /// Date when the account was made a delegated administrator.
  final pulumi.Input<String?>? delegationEnabledDate,

  /// Email address that is associated with the delegated administrator's AWS account.
  final pulumi.Input<String?>? email,

  /// Method by which the delegated administrator's account joined the organization.
  final pulumi.Input<String?>? joinedMethod,

  /// Date when the delegated administrator's account became a part of the organization.
  final pulumi.Input<String?>? joinedTimestamp,

  /// Friendly name of the delegated administrator's account.
  final pulumi.Input<String?>? name,

  /// Service principal of the AWS service for which you want to make the member account a delegated administrator.
  final pulumi.Input<String?>? servicePrincipal,

  /// Status of the delegated administrator's account in the organization.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'arn': ?arn,
      'delegationEnabledDate': ?delegationEnabledDate,
      'email': ?email,
      'joinedMethod': ?joinedMethod,
      'joinedTimestamp': ?joinedTimestamp,
      'name': ?name,
      'servicePrincipal': ?servicePrincipal,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      delegationEnabledDate: pulumi.decodeOptionalInput(
        map['delegationEnabledDate'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      joinedMethod: pulumi.decodeOptionalInput(
        map['joinedMethod'],
        pulumi.decodeString,
      ),
      joinedTimestamp: pulumi.decodeOptionalInput(
        map['joinedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      servicePrincipal: pulumi.decodeOptionalInput(
        map['servicePrincipal'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
