// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDistributionConfigurationDistributionFastLaunchConfigurationSnapshotConfiguration({
  /// The number of pre-provisioned snapshots to keep on hand for a fast-launch enabled Windows AMI.
  required final pulumi.Input<int> targetResourceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetResourceCount': targetResourceCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetResourceCount: pulumi.decodeInput(
        map['targetResourceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
