// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RolloutSequenceAutoUpgradeConfigRolloutCreationScope({
  /// The list of enabled upgrade types.
  /// Current valid values are `CONTROL_PLANE_MINOR`, `CONTROL_PLANE_PATCH`, `NODE_MINOR`, and `NODE_PATCH`.
  final pulumi.Input<List<String>?>? upgradeTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'upgradeTypes': ?upgradeTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      upgradeTypes: pulumi.decodeOptionalInput(
        map['upgradeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
