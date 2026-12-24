// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_policy_target_shape_compute_v1.dart';
import 'distribution_policy_zone_configuration_compute_v1.dart';

class const DistributionPolicyComputeV1({
  /// The distribution shape to which the group converges either proactively or on resize events (depending on the value set in updatePolicy.instanceRedistributionType).
  final pulumi.Input<DistributionPolicyTargetShapeComputeV1?>? targetShape,

  /// Zones where the regional managed instance group will create and manage its instances.
  final pulumi.Input<List<DistributionPolicyZoneConfigurationComputeV1>?>?
  zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetShape':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionPolicyTargetShapeComputeV1,
            String
          >(targetShape, (value) => value.wireValue),
      'zones':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionPolicyZoneConfigurationComputeV1>,
            List<Map<String, dynamic>>
          >(
            zones,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionPolicyZoneConfigurationComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetShape: pulumi.decodeEnumOptionalInput(
        map['targetShape'],
        DistributionPolicyTargetShapeComputeV1.fromValue,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionPolicyZoneConfigurationComputeV1.fromMap,
        ),
      ),
    );
  }
}
