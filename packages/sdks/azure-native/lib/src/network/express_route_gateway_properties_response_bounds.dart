// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Minimum and maximum number of scale units to deploy.
class const ExpressRouteGatewayPropertiesResponseBounds({
  /// Maximum number of scale units deployed for ExpressRoute gateway.
  final pulumi.Input<int?>? max,

  /// Minimum number of scale units deployed for ExpressRoute gateway.
  final pulumi.Input<int?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
    );
  }
}
