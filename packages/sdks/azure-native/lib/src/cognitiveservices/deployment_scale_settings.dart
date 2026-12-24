// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of Cognitive Services account deployment model. (Deprecated, please use Deployment.sku instead.)
class const DeploymentScaleSettings({
  /// Deployment capacity.
  final pulumi.Input<int?>? capacity,

  /// Deployment scale type.
  final pulumi.Input<dynamic>? scaleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity, 'scaleType': ?scaleType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      scaleType: pulumi.decodeOptionalInput(map['scaleType'], (value) => value),
    );
  }
}
