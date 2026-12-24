// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of Cognitive Services account deployment model. (Deprecated, please use Deployment.sku instead.)
class const DeploymentScaleSettingsResponse({
  /// Deployment active capacity. This value might be different from `capacity` if customer recently updated `capacity`.
  required final pulumi.Input<int> activeCapacity,

  /// Deployment capacity.
  final pulumi.Input<int?>? capacity,

  /// Deployment scale type.
  final pulumi.Input<String?>? scaleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeCapacity': activeCapacity,
      'capacity': ?capacity,
      'scaleType': ?scaleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeCapacity: pulumi.decodeInput(
        map['activeCapacity'],
        pulumi.decodeInt,
      ),
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      scaleType: pulumi.decodeOptionalInput(
        map['scaleType'],
        pulumi.decodeString,
      ),
    );
  }
}
