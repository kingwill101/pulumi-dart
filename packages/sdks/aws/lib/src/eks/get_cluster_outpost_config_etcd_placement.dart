// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterOutpostConfigEtcdPlacement({
  /// Placement group spread level for etcd instances.
  required final pulumi.Input<String> spreadLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'spreadLevel': spreadLevel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      spreadLevel: pulumi.decodeInput(map['spreadLevel'], pulumi.decodeString),
    );
  }
}
