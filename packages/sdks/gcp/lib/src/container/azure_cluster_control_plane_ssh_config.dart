// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureClusterControlPlaneSshConfig({
  /// The SSH public key data for VMs managed by Anthos. This accepts the authorizedKeys file format used in OpenSSH according to the sshd(8) manual page.
  required final pulumi.Input<String> authorizedKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'authorizedKey': authorizedKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedKey: pulumi.decodeInput(
        map['authorizedKey'],
        pulumi.decodeString,
      ),
    );
  }
}
