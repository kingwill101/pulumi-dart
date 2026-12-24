// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_organization_member_args_doc}
/// Arguments for getOrganizationMember.
/// {@endtemplate}
/// {@macro pulumi_index_get_organization_member_args_doc}
class const GetOrganizationMemberArgs({
  /// The name of the Pulumi organization.
  required final pulumi.Input<String> organizationName,

  /// The Pulumi Cloud username (backing identity-provider login) to look up.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationName': organizationName,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
