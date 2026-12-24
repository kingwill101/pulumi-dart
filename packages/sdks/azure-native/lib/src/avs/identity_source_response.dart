// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// vCenter Single Sign On Identity Source
class const IdentitySourceResponse({
  /// The domain's NetBIOS name
  final pulumi.Input<String?>? alias,

  /// The base distinguished name for groups
  final pulumi.Input<String?>? baseGroupDN,

  /// The base distinguished name for users
  final pulumi.Input<String?>? baseUserDN,

  /// The domain's DNS name
  final pulumi.Input<String?>? domain,

  /// The name of the identity source
  final pulumi.Input<String?>? name,

  /// The password of the Active Directory user with a minimum of read-only access to
  /// Base DN for users and groups.
  final pulumi.Input<String?>? password,

  /// Primary server URL
  final pulumi.Input<String?>? primaryServer,

  /// Secondary server URL
  final pulumi.Input<String?>? secondaryServer,

  /// Protect LDAP communication using SSL certificate (LDAPS)
  final pulumi.Input<String?>? ssl,

  /// The ID of an Active Directory user with a minimum of read-only access to Base
  /// DN for users and group
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'baseGroupDN': ?baseGroupDN,
      'baseUserDN': ?baseUserDN,
      'domain': ?domain,
      'name': ?name,
      'password': ?password,
      'primaryServer': ?primaryServer,
      'secondaryServer': ?secondaryServer,
      'ssl': ?ssl,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      baseGroupDN: pulumi.decodeOptionalInput(
        map['baseGroupDN'],
        pulumi.decodeString,
      ),
      baseUserDN: pulumi.decodeOptionalInput(
        map['baseUserDN'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      primaryServer: pulumi.decodeOptionalInput(
        map['primaryServer'],
        pulumi.decodeString,
      ),
      secondaryServer: pulumi.decodeOptionalInput(
        map['secondaryServer'],
        pulumi.decodeString,
      ),
      ssl: pulumi.decodeOptionalInput(map['ssl'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
