// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_gateway_properties_response_bounds.dart';

/// Configuration for auto scaling.
class const ExpressRouteGatewayPropertiesResponseAutoScaleConfiguration({
  /// Minimum and maximum number of scale units to deploy.
  final pulumi.Input<ExpressRouteGatewayPropertiesResponseBounds?>? bounds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bounds':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteGatewayPropertiesResponseBounds,
            Map<String, dynamic>
          >(bounds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bounds: pulumi.decodeOptionalObjectInput(
        map['bounds'],
        ExpressRouteGatewayPropertiesResponseBounds.fromMap,
      ),
    );
  }
}
