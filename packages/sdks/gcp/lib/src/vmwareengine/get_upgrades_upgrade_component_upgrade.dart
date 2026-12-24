// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUpgradesUpgradeComponentUpgrade({
  /// The type of vmware component being upgraded.
  required final pulumi.Input<String> componentType,

  /// Component's upgrade state.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'componentType': componentType, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentType: pulumi.decodeInput(
        map['componentType'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
