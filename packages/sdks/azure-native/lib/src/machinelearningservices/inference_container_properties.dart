// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route.dart';

class const InferenceContainerProperties({
  /// The route to check the liveness of the inference server container.
  final pulumi.Input<Route?>? livenessRoute,

  /// The route to check the readiness of the inference server container.
  final pulumi.Input<Route?>? readinessRoute,

  /// The port to send the scoring requests to, within the inference server container.
  final pulumi.Input<Route?>? scoringRoute,

  /// The route to check the startup of the application in the container.
  final pulumi.Input<Route?>? startupRoute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'livenessRoute':
          ?pulumi.Input.mapOptionalInputValue<Route, Map<String, dynamic>>(
            livenessRoute,
            (value) => value.toMap(),
          ),
      'readinessRoute':
          ?pulumi.Input.mapOptionalInputValue<Route, Map<String, dynamic>>(
            readinessRoute,
            (value) => value.toMap(),
          ),
      'scoringRoute':
          ?pulumi.Input.mapOptionalInputValue<Route, Map<String, dynamic>>(
            scoringRoute,
            (value) => value.toMap(),
          ),
      'startupRoute':
          ?pulumi.Input.mapOptionalInputValue<Route, Map<String, dynamic>>(
            startupRoute,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      livenessRoute: pulumi.decodeOptionalObjectInput(
        map['livenessRoute'],
        Route.fromMap,
      ),
      readinessRoute: pulumi.decodeOptionalObjectInput(
        map['readinessRoute'],
        Route.fromMap,
      ),
      scoringRoute: pulumi.decodeOptionalObjectInput(
        map['scoringRoute'],
        Route.fromMap,
      ),
      startupRoute: pulumi.decodeOptionalObjectInput(
        map['startupRoute'],
        Route.fromMap,
      ),
    );
  }
}
