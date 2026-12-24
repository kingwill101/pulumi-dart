// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterWindowsProfile({
  /// The username associated with the administrator account of the Windows VMs.
  required final pulumi.Input<String> adminUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'adminUsername': adminUsername};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsername: pulumi.decodeInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
    );
  }
}
