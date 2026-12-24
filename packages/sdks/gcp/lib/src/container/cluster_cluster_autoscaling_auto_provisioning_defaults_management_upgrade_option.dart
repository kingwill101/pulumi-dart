// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterAutoscalingAutoProvisioningDefaultsManagementUpgradeOption({
  /// This field is set when upgrades are about to commence with the approximate start time for the upgrades, in RFC3339 text format.
  final pulumi.Input<String?>? autoUpgradeStartTime,

  /// Description of the cluster.
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeStartTime': ?autoUpgradeStartTime,
      'description': ?description,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeStartTime: pulumi.decodeOptionalInput(
        map['autoUpgradeStartTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
