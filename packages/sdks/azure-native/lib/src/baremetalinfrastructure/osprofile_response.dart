// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the operating system settings for the Azure Bare Metal instance.
class const OSProfileResponse({
  /// Specifies the host OS name of the Azure Bare Metal instance.
  final pulumi.Input<String?>? computerName,

  /// This property allows you to specify the type of the OS.
  final pulumi.Input<String?>? osType,

  /// Specifies the SSH public key used to access the operating system.
  final pulumi.Input<String?>? sshPublicKey,

  /// Specifies version of operating system.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computerName': ?computerName,
      'osType': ?osType,
      'sshPublicKey': ?sshPublicKey,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      sshPublicKey: pulumi.decodeOptionalInput(
        map['sshPublicKey'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
