// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BrokerLdapServerMetadata({
  /// List of fully qualified domain names of the LDAP server and optional failover server.
  final pulumi.Input<List<String>?>? hosts,

  /// Fully qualified name of the directory to search for a user's groups.
  final pulumi.Input<String?>? roleBase,

  /// LDAP attribute that identifies the group name attribute in the object returned from the group membership query.
  final pulumi.Input<String?>? roleName,

  /// Search criteria for groups.
  final pulumi.Input<String?>? roleSearchMatching,

  /// Whether the directory search scope is the entire sub-tree.
  final pulumi.Input<bool?>? roleSearchSubtree,

  /// Service account password.
  final pulumi.Input<String?>? serviceAccountPassword,

  /// Service account username.
  final pulumi.Input<String?>? serviceAccountUsername,

  /// Fully qualified name of the directory where you want to search for users.
  final pulumi.Input<String?>? userBase,

  /// Name of the LDAP attribute for the user group membership.
  final pulumi.Input<String?>? userRoleName,

  /// Search criteria for users.
  final pulumi.Input<String?>? userSearchMatching,

  /// Whether the directory search scope is the entire sub-tree.
  final pulumi.Input<bool?>? userSearchSubtree,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hosts': ?hosts,
      'roleBase': ?roleBase,
      'roleName': ?roleName,
      'roleSearchMatching': ?roleSearchMatching,
      'roleSearchSubtree': ?roleSearchSubtree,
      'serviceAccountPassword': ?serviceAccountPassword,
      'serviceAccountUsername': ?serviceAccountUsername,
      'userBase': ?userBase,
      'userRoleName': ?userRoleName,
      'userSearchMatching': ?userSearchMatching,
      'userSearchSubtree': ?userSearchSubtree,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleBase: pulumi.decodeOptionalInput(
        map['roleBase'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      roleSearchMatching: pulumi.decodeOptionalInput(
        map['roleSearchMatching'],
        pulumi.decodeString,
      ),
      roleSearchSubtree: pulumi.decodeOptionalInput(
        map['roleSearchSubtree'],
        pulumi.decodeBool,
      ),
      serviceAccountPassword: pulumi.decodeOptionalInput(
        map['serviceAccountPassword'],
        pulumi.decodeString,
      ),
      serviceAccountUsername: pulumi.decodeOptionalInput(
        map['serviceAccountUsername'],
        pulumi.decodeString,
      ),
      userBase: pulumi.decodeOptionalInput(
        map['userBase'],
        pulumi.decodeString,
      ),
      userRoleName: pulumi.decodeOptionalInput(
        map['userRoleName'],
        pulumi.decodeString,
      ),
      userSearchMatching: pulumi.decodeOptionalInput(
        map['userSearchMatching'],
        pulumi.decodeString,
      ),
      userSearchSubtree: pulumi.decodeOptionalInput(
        map['userSearchSubtree'],
        pulumi.decodeBool,
      ),
    );
  }
}
