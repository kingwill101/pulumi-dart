// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the elasticity profile of the standby container group pools.
class const StandbyContainerGroupPoolElasticityProfileResponse({
  /// Specifies maximum number of standby container groups in the standby pool.
  required final pulumi.Input<double> maxReadyCapacity,

  /// Specifies refill policy of the pool.
  final pulumi.Input<String?>? refillPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReadyCapacity': maxReadyCapacity,
      'refillPolicy': ?refillPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReadyCapacity: pulumi.decodeInput(
        map['maxReadyCapacity'],
        pulumi.decodeNumber,
      ),
      refillPolicy: pulumi.decodeOptionalInput(
        map['refillPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
