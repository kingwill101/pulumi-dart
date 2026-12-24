// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationSubBlockHealthInfo({
  /// The number of degraded hosts in the reservation sub-block.
  required final pulumi.Input<int> degradedHostCount,

  /// The number of degraded infrastructure (e.g. NVLink domain) in the reservation sub-block.
  required final pulumi.Input<int> degradedInfraCount,

  /// The health status of the reservation sub-block.
  required final pulumi.Input<String> healthStatus,

  /// The number of healthy hosts in the reservation sub-block.
  required final pulumi.Input<int> healthyHostCount,

  /// The number of healthy infrastructure (e.g. NVLink domain) in the reservation sub-block.
  required final pulumi.Input<int> healthyInfraCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'degradedHostCount': degradedHostCount,
      'degradedInfraCount': degradedInfraCount,
      'healthStatus': healthStatus,
      'healthyHostCount': healthyHostCount,
      'healthyInfraCount': healthyInfraCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      degradedHostCount: pulumi.decodeInput(
        map['degradedHostCount'],
        pulumi.decodeInt,
      ),
      degradedInfraCount: pulumi.decodeInput(
        map['degradedInfraCount'],
        pulumi.decodeInt,
      ),
      healthStatus: pulumi.decodeInput(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      healthyHostCount: pulumi.decodeInput(
        map['healthyHostCount'],
        pulumi.decodeInt,
      ),
      healthyInfraCount: pulumi.decodeInput(
        map['healthyInfraCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
