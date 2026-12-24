// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionInstanceGroupManagerTargetSizePolicy({
  /// The mode of target size policy based on which the MIG creates its VMs individually or all at once. Values: "BULK", "INDIVIDUAL".
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(mode: pulumi.decodeInput(map['mode'], pulumi.decodeString));
  }
}
