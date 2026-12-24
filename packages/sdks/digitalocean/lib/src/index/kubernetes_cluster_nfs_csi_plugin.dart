// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterNfsCsiPlugin({
  /// Boolean flag whether the NFS CSI plugin should be enabled or not.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool));
  }
}
