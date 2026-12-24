// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_policy_zone_configuration_response_compute_beta.dart';

class const DistributionPolicyResponseComputeBeta({
  /// The distribution shape to which the group converges either proactively or on resize events (depending on the value set in updatePolicy.instanceRedistributionType).
  required final pulumi.Input<String> targetShape,

  /// Zones where the regional managed instance group will create and manage its instances.
  required final pulumi.Input<
    List<DistributionPolicyZoneConfigurationResponseComputeBeta>
  >
  zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetShape': targetShape,
      'zones':
          pulumi.Input.mapInputValue<
            List<DistributionPolicyZoneConfigurationResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            zones,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionPolicyZoneConfigurationResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetShape: pulumi.decodeInput(map['targetShape'], pulumi.decodeString),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionPolicyZoneConfigurationResponseComputeBeta.fromMap,
        ),
      ),
    );
  }
}
