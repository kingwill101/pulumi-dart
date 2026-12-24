// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route.dart';
import 'http_route_target.dart';

/// Http Route rule.
class const HttpRouteRule({
  /// Description of rule. Optional.
  final pulumi.Input<String?>? description,

  /// Routing configuration that will allow matches on specific paths/headers.
  final pulumi.Input<List<HttpRoute>?>? routes,

  /// Targets- container apps, revisions, labels
  final pulumi.Input<List<HttpRouteTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) => pulumi.Input.encodeList<HttpRoute, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<HttpRouteTarget, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, HttpRoute.fromMap),
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(value, HttpRouteTarget.fromMap),
      ),
    );
  }
}
