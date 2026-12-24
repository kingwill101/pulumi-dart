// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AutoUpgradeOptions defines the set of options for the user to control how the Auto Upgrades will proceed.
class const AutoUpgradeOptionsResponseContainerV1beta1({
  /// [Output only] This field is set when upgrades are about to commence with the approximate start time for the upgrades, in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
  required final pulumi.Input<String> autoUpgradeStartTime,

  /// [Output only] This field is set when upgrades are about to commence with the description of the upgrade.
  required final pulumi.Input<String> description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeStartTime': autoUpgradeStartTime,
      'description': description,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeStartTime: pulumi.decodeInput(
        map['autoUpgradeStartTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
    );
  }
}
