// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigTaintConfig({
  /// Architecture taint behavior. Controls, how we apply taints based on the node architecture.
  required final pulumi.Input<String> architectureTaintBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architectureTaintBehavior': architectureTaintBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architectureTaintBehavior: pulumi.decodeInput(
        map['architectureTaintBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
