// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_response.dart';

class const InferenceContainerPropertiesRegistryEnvironmentVersionResponse({
  /// The route to check the liveness of the inference server container.
  final pulumi.Input<RouteResponse?>? livenessRoute,

  /// The route to check the readiness of the inference server container.
  final pulumi.Input<RouteResponse?>? readinessRoute,

  /// The port to send the scoring requests to, within the inference server container.
  final pulumi.Input<RouteResponse?>? scoringRoute,

  /// The route to check the startup of the application in the container.
  final pulumi.Input<RouteResponse?>? startupRoute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'livenessRoute':
          ?pulumi.Input.mapOptionalInputValue<
            RouteResponse,
            Map<String, dynamic>
          >(livenessRoute, (value) => value.toMap()),
      'readinessRoute':
          ?pulumi.Input.mapOptionalInputValue<
            RouteResponse,
            Map<String, dynamic>
          >(readinessRoute, (value) => value.toMap()),
      'scoringRoute':
          ?pulumi.Input.mapOptionalInputValue<
            RouteResponse,
            Map<String, dynamic>
          >(scoringRoute, (value) => value.toMap()),
      'startupRoute':
          ?pulumi.Input.mapOptionalInputValue<
            RouteResponse,
            Map<String, dynamic>
          >(startupRoute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      livenessRoute: pulumi.decodeOptionalObjectInput(
        map['livenessRoute'],
        RouteResponse.fromMap,
      ),
      readinessRoute: pulumi.decodeOptionalObjectInput(
        map['readinessRoute'],
        RouteResponse.fromMap,
      ),
      scoringRoute: pulumi.decodeOptionalObjectInput(
        map['scoringRoute'],
        RouteResponse.fromMap,
      ),
      startupRoute: pulumi.decodeOptionalObjectInput(
        map['startupRoute'],
        RouteResponse.fromMap,
      ),
    );
  }
}
