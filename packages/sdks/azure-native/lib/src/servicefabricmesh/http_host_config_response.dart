// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_config_response.dart';

/// Describes the hostname properties for http routing.
class const HttpHostConfigResponse({
  /// http hostname config name.
  required final pulumi.Input<String> name,

  /// Route information to use for routing. Routes are processed in the order they are specified. Specify routes that are more specific before routes that can handle general cases.
  required final pulumi.Input<List<HttpRouteConfigResponse>> routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'routes':
          pulumi.Input.mapInputValue<
            List<HttpRouteConfigResponse>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routes: pulumi.decodeInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, HttpRouteConfigResponse.fromMap),
      ),
    );
  }
}
