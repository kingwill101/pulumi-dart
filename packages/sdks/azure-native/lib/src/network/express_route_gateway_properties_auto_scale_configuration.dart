// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_gateway_properties_bounds.dart';

/// Configuration for auto scaling.
class const ExpressRouteGatewayPropertiesAutoScaleConfiguration({
  /// Minimum and maximum number of scale units to deploy.
  final pulumi.Input<ExpressRouteGatewayPropertiesBounds?>? bounds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bounds':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteGatewayPropertiesBounds,
            Map<String, dynamic>
          >(bounds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bounds: pulumi.decodeOptionalObjectInput(
        map['bounds'],
        ExpressRouteGatewayPropertiesBounds.fromMap,
      ),
    );
  }
}
