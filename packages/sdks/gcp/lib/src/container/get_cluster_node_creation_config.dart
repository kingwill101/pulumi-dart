// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodeCreationConfig({
  /// NodeCreationMode defines the settings of node creation mode.
  /// Accepted values are:
  /// * VIA_KUBELET: Kubelet registers itself.
  /// * VIA_CONTROL_PLANE: gcp-controller-manager automatically creates the node object after CSR approval.
  required final pulumi.Input<String> nodeCreationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeCreationMode': nodeCreationMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeCreationMode: pulumi.decodeInput(
        map['nodeCreationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
