// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies policy and settings for SSH access.
class ComputeInstanceSshSettings {
  /// Specifies the SSH rsa public key file as a string. Use "ssh-keygen -t rsa -b 2048" to generate your SSH key pairs.
  final pulumi.Input<String?>? adminPublicKey;

  /// State of the public SSH port. Possible values are: Disabled - Indicates that the public ssh port is closed on this instance. Enabled - Indicates that the public ssh port is open and accessible according to the VNet/subnet policy if applicable.
  final pulumi.Input<dynamic>? sshPublicAccess;

  /// Creates a new [ComputeInstanceSshSettings].
  /// [adminPublicKey] Specifies the SSH rsa public key file as a string. Use "ssh-keygen -t rsa -b 2048" to generate your SSH key pairs.
  /// [sshPublicAccess] State of the public SSH port. Possible values are: Disabled - Indicates that the public ssh port is closed on this instance. Enabled - Indicates that the public ssh port is open and accessible according to the VNet/subnet policy if applicable.
  new({this.adminPublicKey, pulumi.Input<dynamic>? sshPublicAccess})
    : sshPublicAccess = sshPublicAccess ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPublicKey': ?adminPublicKey,
      'sshPublicAccess': ?sshPublicAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPublicKey: pulumi.decodeOptionalInput(
        map['adminPublicKey'],
        pulumi.decodeString,
      ),
      sshPublicAccess: pulumi.decodeOptionalInput(
        map['sshPublicAccess'],
        (value) => value,
      ),
    );
  }
}
