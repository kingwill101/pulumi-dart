// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterClusterAutoscalingAutoProvisioningDefaultManagementUpgradeOption({
  /// This field is set when upgrades are about to commence with the approximate start time for the upgrades, in RFC3339 text format.
  required final pulumi.Input<String> autoUpgradeStartTime,

  /// This field is set when upgrades are about to commence with the description of the upgrade.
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
