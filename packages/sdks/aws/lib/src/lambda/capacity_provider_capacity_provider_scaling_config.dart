// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_provider_capacity_provider_scaling_config_scaling_policy.dart';

class const CapacityProviderCapacityProviderScalingConfig({
  /// Maximum number of VCPUs for the Capacity Provider.
  required final pulumi.Input<int> maxVcpuCount,

  /// Scaling mode for the Capacity Provider. Valid values are `"Auto"` and `"Manual"`. Defaults to `"Auto"`.
  required final pulumi.Input<String> scalingMode,

  /// List of scaling policies. Only required if `scalingMode` is set to `"Manual"`. See Scaling Policies below.
  required final pulumi.Input<
    List<CapacityProviderCapacityProviderScalingConfigScalingPolicy>
  >
  scalingPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxVcpuCount': maxVcpuCount,
      'scalingMode': scalingMode,
      'scalingPolicies':
          pulumi.Input.mapInputValue<
            List<CapacityProviderCapacityProviderScalingConfigScalingPolicy>,
            List<Map<String, dynamic>>
          >(
            scalingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  CapacityProviderCapacityProviderScalingConfigScalingPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxVcpuCount: pulumi.decodeInput(map['maxVcpuCount'], pulumi.decodeInt),
      scalingMode: pulumi.decodeInput(map['scalingMode'], pulumi.decodeString),
      scalingPolicies: pulumi.decodeInput(
        map['scalingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          CapacityProviderCapacityProviderScalingConfigScalingPolicy.fromMap,
        ),
      ),
    );
  }
}
