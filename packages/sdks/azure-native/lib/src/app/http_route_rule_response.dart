// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_response.dart';
import 'http_route_target_response.dart';

/// Http Route rule.
class const HttpRouteRuleResponse({
  /// Description of rule. Optional.
  final pulumi.Input<String?>? description,

  /// Routing configuration that will allow matches on specific paths/headers.
  final pulumi.Input<List<HttpRouteResponse>?>? routes,

  /// Targets- container apps, revisions, labels
  final pulumi.Input<List<HttpRouteTargetResponse>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteResponse>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteTargetResponse>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteTargetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
        (value) => pulumi.decodeObjectList(value, HttpRouteResponse.fromMap),
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) =>
            pulumi.decodeObjectList(value, HttpRouteTargetResponse.fromMap),
      ),
    );
  }
}
