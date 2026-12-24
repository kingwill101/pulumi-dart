// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BrokerUser({
  /// Whether to enable access to the [ActiveMQ Web Console](http://activemq.apache.org/web-console.html) for the user. Applies to `engineType` of `ActiveMQ` only.
  final pulumi.Input<bool?>? consoleAccess,

  /// List of groups (20 maximum) to which the ActiveMQ user belongs. Applies to `engineType` of `ActiveMQ` only.
  final pulumi.Input<List<String>?>? groups,

  /// Password of the user. Must be 12 to 250 characters long, contain at least 4 unique characters, and must not contain commas.
  required final pulumi.Input<String> password,

  /// Whether to set replication user. Defaults to `false`.
  final pulumi.Input<bool?>? replicationUser,

  /// Username of the user.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consoleAccess': ?consoleAccess,
      'groups': ?groups,
      'password': password,
      'replicationUser': ?replicationUser,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleAccess: pulumi.decodeOptionalInput(
        map['consoleAccess'],
        pulumi.decodeBool,
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      replicationUser: pulumi.decodeOptionalInput(
        map['replicationUser'],
        pulumi.decodeBool,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
