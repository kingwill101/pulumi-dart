// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfigurationOsProfile({
  /// The name of the administrator account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> adminUsername,

  /// The SSH public key that is used to authenticate with the Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sshPrivateKey,

  /// The SSH private key that is used to authenticate with the Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sshPublicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': adminUsername,
      'sshPrivateKey': sshPrivateKey,
      'sshPublicKey': sshPublicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsername: pulumi.decodeInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      sshPrivateKey: pulumi.decodeInput(
        map['sshPrivateKey'],
        pulumi.decodeString,
      ),
      sshPublicKey: pulumi.decodeInput(
        map['sshPublicKey'],
        pulumi.decodeString,
      ),
    );
  }
}
