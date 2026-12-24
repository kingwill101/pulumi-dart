// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies policy and settings for SSH access.
class ComputeInstanceSshSettingsResponse {
  /// Specifies the SSH rsa public key file as a string. Use "ssh-keygen -t rsa -b 2048" to generate your SSH key pairs.
  final pulumi.Input<String?>? adminPublicKey;

  /// Describes the admin user name.
  final pulumi.Input<String> adminUserName;

  /// Describes the port for connecting through SSH.
  final pulumi.Input<int> sshPort;

  /// State of the public SSH port. Possible values are: Disabled - Indicates that the public ssh port is closed on this instance. Enabled - Indicates that the public ssh port is open and accessible according to the VNet/subnet policy if applicable.
  final pulumi.Input<String?>? sshPublicAccess;

  /// Creates a new [ComputeInstanceSshSettingsResponse].
  /// [adminPublicKey] Specifies the SSH rsa public key file as a string. Use "ssh-keygen -t rsa -b 2048" to generate your SSH key pairs.
  /// [adminUserName] Describes the admin user name.
  /// [sshPort] Describes the port for connecting through SSH.
  /// [sshPublicAccess] State of the public SSH port. Possible values are: Disabled - Indicates that the public ssh port is closed on this instance. Enabled - Indicates that the public ssh port is open and accessible according to the VNet/subnet policy if applicable.
  new({
    this.adminPublicKey,
    required this.adminUserName,
    required this.sshPort,
    pulumi.Input<String?>? sshPublicAccess,
  }) : sshPublicAccess = sshPublicAccess ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPublicKey': ?adminPublicKey,
      'adminUserName': adminUserName,
      'sshPort': sshPort,
      'sshPublicAccess': ?sshPublicAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPublicKey: pulumi.decodeOptionalInput(
        map['adminPublicKey'],
        pulumi.decodeString,
      ),
      adminUserName: pulumi.decodeInput(
        map['adminUserName'],
        pulumi.decodeString,
      ),
      sshPort: pulumi.decodeInput(map['sshPort'], pulumi.decodeInt),
      sshPublicAccess: pulumi.decodeOptionalInput(
        map['sshPublicAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
