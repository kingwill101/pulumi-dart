// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OrganizationDelegatedAdminAccount resources.
class const OrganizationDelegatedAdminAccountState({
  /// An organization member account ID that you want to designate as a delegated administrator.
  final pulumi.Input<String?>? accountId,

  /// ARN of the delegated administrator's account.
  final pulumi.Input<String?>? arn,

  /// The email address that is associated with the delegated administrator's AWS account.
  final pulumi.Input<String?>? email,

  /// The friendly name of the delegated administrator's account.
  final pulumi.Input<String?>? name,

  /// The AWS CloudTrail service principal name.
  final pulumi.Input<String?>? servicePrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'arn': ?arn,
      'email': ?email,
      'name': ?name,
      'servicePrincipal': ?servicePrincipal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      servicePrincipal: pulumi.decodeOptionalInput(
        map['servicePrincipal'],
        pulumi.decodeString,
      ),
    );
  }
}
