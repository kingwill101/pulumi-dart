// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterAciConnectorLinux({
  /// The subnet name for the virtual nodes to run.
  required final pulumi.Input<String> subnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetName': subnetName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetName: pulumi.decodeInput(map['subnetName'], pulumi.decodeString),
    );
  }
}
