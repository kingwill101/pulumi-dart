// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters that affect network cost estimations.
class const VirtualMachinePreferencesNetworkCostParametersResponse({
  /// Optional. An estimated percentage of priced outbound traffic (egress traffic) from the measured outbound traffic. Must be in the interval [0, 100].
  required final pulumi.Input<int> estimatedEgressTrafficPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedEgressTrafficPercentage': estimatedEgressTrafficPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      estimatedEgressTrafficPercentage: pulumi.decodeInput(
        map['estimatedEgressTrafficPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
