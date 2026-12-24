// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterLinuxProfileSshKey({
  /// The Public SSH Key used to access the cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyData': keyData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyData: pulumi.decodeInput(map['keyData'], pulumi.decodeString),
    );
  }
}
