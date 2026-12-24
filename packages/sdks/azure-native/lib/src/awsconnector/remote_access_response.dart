// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of RemoteAccess
class const RemoteAccessResponse({
  /// Property ec2SshKey
  final pulumi.Input<String?>? ec2SshKey,

  /// Property sourceSecurityGroups
  final pulumi.Input<List<String>?>? sourceSecurityGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ec2SshKey': ?ec2SshKey,
      'sourceSecurityGroups': ?sourceSecurityGroups,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ec2SshKey: pulumi.decodeOptionalInput(
        map['ec2SshKey'],
        pulumi.decodeString,
      ),
      sourceSecurityGroups: pulumi.decodeOptionalInput(
        map['sourceSecurityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
