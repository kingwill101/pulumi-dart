// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementAcceleratorTotalMemoryMib({
  /// Maximum.
  required final pulumi.Input<int> max,

  /// Minimum.
  required final pulumi.Input<int> min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': max, 'min': min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeInput(map['min'], pulumi.decodeInt),
    );
  }
}
