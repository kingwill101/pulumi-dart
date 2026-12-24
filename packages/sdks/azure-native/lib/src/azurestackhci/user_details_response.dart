// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// User configuration.
class const UserDetailsResponse({
  /// Location of the secret used for authentication.
  final pulumi.Input<String?>? secretLocation,

  /// Type of the secret used for authentication.
  required final pulumi.Input<String> secretType,

  /// SSH Public Key for the user.
  final pulumi.Input<List<String>?>? sshPubKey,

  /// Name of the user.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretLocation': ?secretLocation,
      'secretType': secretType,
      'sshPubKey': ?sshPubKey,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretLocation: pulumi.decodeOptionalInput(
        map['secretLocation'],
        pulumi.decodeString,
      ),
      secretType: pulumi.decodeInput(map['secretType'], pulumi.decodeString),
      sshPubKey: pulumi.decodeOptionalInput(
        map['sshPubKey'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
