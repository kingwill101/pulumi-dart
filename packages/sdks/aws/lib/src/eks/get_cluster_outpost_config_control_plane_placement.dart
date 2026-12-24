// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterOutpostConfigControlPlanePlacement({
  /// The name of the placement group for the Kubernetes control plane instances.
  required final pulumi.Input<String> groupName,

  /// Placement group spread level for etcd instances.
  required final pulumi.Input<String> spreadLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': groupName,
      'spreadLevel': spreadLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      spreadLevel: pulumi.decodeInput(map['spreadLevel'], pulumi.decodeString),
    );
  }
}
