// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LDAP search scope
class const LdapSearchScopeOptResponse({
  /// This specifies the group DN, which overrides the base DN for group lookups.
  final pulumi.Input<String?>? groupDN,

  /// This specifies the custom LDAP search filter to be used when looking up group membership from LDAP server.
  final pulumi.Input<String?>? groupMembershipFilter,

  /// This specifies the user DN, which overrides the base DN for user lookups.
  final pulumi.Input<String?>? userDN,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupDN': ?groupDN,
      'groupMembershipFilter': ?groupMembershipFilter,
      'userDN': ?userDN,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupDN: pulumi.decodeOptionalInput(map['groupDN'], pulumi.decodeString),
      groupMembershipFilter: pulumi.decodeOptionalInput(
        map['groupMembershipFilter'],
        pulumi.decodeString,
      ),
      userDN: pulumi.decodeOptionalInput(map['userDN'], pulumi.decodeString),
    );
  }
}
