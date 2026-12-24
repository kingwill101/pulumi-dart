// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBrokerUser({
  /// Whether to enable access to the ActiveMQ Web Console for the user.
  required final pulumi.Input<bool> consoleAccess,

  /// List of groups to which the ActiveMQ user belongs.
  required final pulumi.Input<List<String>> groups,

  /// Whether to set replication user.
  required final pulumi.Input<bool> replicationUser,

  /// Username of the user.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consoleAccess': consoleAccess,
      'groups': groups,
      'replicationUser': replicationUser,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleAccess: pulumi.decodeInput(
        map['consoleAccess'],
        pulumi.decodeBool,
      ),
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicationUser: pulumi.decodeInput(
        map['replicationUser'],
        pulumi.decodeBool,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
