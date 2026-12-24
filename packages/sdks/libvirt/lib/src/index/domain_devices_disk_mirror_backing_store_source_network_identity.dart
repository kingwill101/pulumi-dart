// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceNetworkIdentity({
  /// Configures the agent socket for network identity in the backing store source.
  final pulumi.Input<String?>? agentSock,

  /// Sets the group identifier for network identity in the backing store source.
  final pulumi.Input<String?>? group,

  /// Defines the key file used for network identity in the backing store source configuration.
  final pulumi.Input<String?>? keyfile,

  /// Configures the user associated with the network identity in the backing store source.
  final pulumi.Input<String?>? user,

  /// Sets the user name for network identity in the backing store source configuration.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSock': ?agentSock,
      'group': ?group,
      'keyfile': ?keyfile,
      'user': ?user,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentSock: pulumi.decodeOptionalInput(
        map['agentSock'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      keyfile: pulumi.decodeOptionalInput(map['keyfile'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
