// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementNetworkBandwidthGbp({
  /// Maximum.
  required final pulumi.Input<double> max,

  /// Minimum.
  required final pulumi.Input<double> min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': max, 'min': min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeInput(map['max'], pulumi.decodeNumber),
      min: pulumi.decodeInput(map['min'], pulumi.decodeNumber),
    );
  }
}
