// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodeCreationConfig({
  /// Sets the node creation mode. Available options include `VIA_KUBELET` and `VIA_CONTROL_PLANE`.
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
