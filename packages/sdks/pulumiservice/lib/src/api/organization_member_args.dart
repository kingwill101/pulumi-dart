// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_organization_member_args_doc}
/// The set of arguments for OrganizationMember.
/// {@endtemplate}
/// {@macro pulumi_api_organization_member_args_doc}
class const OrganizationMemberArgs({
  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The built-in role assigned to the new member. Must be `member`, `admin`, `billing-manager`, `reader`, `builder` or `maintainer`. In an organization with a default role, `member` puts the new member on the default role, and the member follows it when an admin changes it. `reader`, `builder` and `maintainer` assign the Reader, Builder or Maintainer role to the new member explicitly, so the member keeps it when the default role changes; they are available only in organizations with a default role.
  required final pulumi.Input<String> role,

  /// The user login name
  required final pulumi.Input<String> userLogin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orgName': orgName,
      'role': role,
      'userLogin': userLogin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      userLogin: pulumi.decodeInput(map['userLogin'], pulumi.decodeString),
    );
  }
}
