// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBrokerLdapServerMetadata({
  /// List of a fully qualified domain name of the LDAP server and an optional failover server.
  required final pulumi.Input<List<String>> hosts,

  /// Fully qualified name of the directory to search for a user's groups.
  required final pulumi.Input<String> roleBase,

  /// LDAP attribute that identifies the group name attribute in the object returned from the group membership query.
  required final pulumi.Input<String> roleName,

  /// Search criteria for groups.
  required final pulumi.Input<String> roleSearchMatching,

  /// Whether the directory search scope is the entire sub-tree.
  required final pulumi.Input<bool> roleSearchSubtree,

  /// Service account password.
  required final pulumi.Input<String> serviceAccountPassword,

  /// Service account username.
  required final pulumi.Input<String> serviceAccountUsername,

  /// Fully qualified name of the directory where you want to search for users.
  required final pulumi.Input<String> userBase,

  /// Name of the LDAP attribute for the user group membership.
  required final pulumi.Input<String> userRoleName,

  /// Search criteria for users.
  required final pulumi.Input<String> userSearchMatching,

  /// Whether the directory search scope is the entire sub-tree.
  required final pulumi.Input<bool> userSearchSubtree,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hosts': hosts,
      'roleBase': roleBase,
      'roleName': roleName,
      'roleSearchMatching': roleSearchMatching,
      'roleSearchSubtree': roleSearchSubtree,
      'serviceAccountPassword': serviceAccountPassword,
      'serviceAccountUsername': serviceAccountUsername,
      'userBase': userBase,
      'userRoleName': userRoleName,
      'userSearchMatching': userSearchMatching,
      'userSearchSubtree': userSearchSubtree,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleBase: pulumi.decodeInput(map['roleBase'], pulumi.decodeString),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
      roleSearchMatching: pulumi.decodeInput(
        map['roleSearchMatching'],
        pulumi.decodeString,
      ),
      roleSearchSubtree: pulumi.decodeInput(
        map['roleSearchSubtree'],
        pulumi.decodeBool,
      ),
      serviceAccountPassword: pulumi.decodeInput(
        map['serviceAccountPassword'],
        pulumi.decodeString,
      ),
      serviceAccountUsername: pulumi.decodeInput(
        map['serviceAccountUsername'],
        pulumi.decodeString,
      ),
      userBase: pulumi.decodeInput(map['userBase'], pulumi.decodeString),
      userRoleName: pulumi.decodeInput(
        map['userRoleName'],
        pulumi.decodeString,
      ),
      userSearchMatching: pulumi.decodeInput(
        map['userSearchMatching'],
        pulumi.decodeString,
      ),
      userSearchSubtree: pulumi.decodeInput(
        map['userSearchSubtree'],
        pulumi.decodeBool,
      ),
    );
  }
}
