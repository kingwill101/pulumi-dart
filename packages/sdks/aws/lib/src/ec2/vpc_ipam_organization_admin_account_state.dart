// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcIpamOrganizationAdminAccount resources.
class const VpcIpamOrganizationAdminAccountState({
  /// Organizations ARN for the delegate account.
  final pulumi.Input<String?>? arn,
  final pulumi.Input<String?>? delegatedAdminAccountId,

  /// Organizations email for the delegate account.
  final pulumi.Input<String?>? email,

  /// Organizations name for the delegate account.
  final pulumi.Input<String?>? name,

  /// AWS service principal.
  final pulumi.Input<String?>? servicePrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'delegatedAdminAccountId': ?delegatedAdminAccountId,
      'email': ?email,
      'name': ?name,
      'servicePrincipal': ?servicePrincipal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      delegatedAdminAccountId: pulumi.decodeOptionalInput(
        map['delegatedAdminAccountId'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      servicePrincipal: pulumi.decodeOptionalInput(
        map['servicePrincipal'],
        pulumi.decodeString,
      ),
    );
  }
}
