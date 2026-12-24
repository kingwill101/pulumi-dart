// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_destination.dart';
import 'http_route_match_rule.dart';

/// Describes the hostname properties for http routing.
class const HttpRouteConfig({
  /// Describes destination endpoint for routing traffic.
  required final pulumi.Input<GatewayDestination> destination,

  /// Describes a rule for http route matching.
  required final pulumi.Input<HttpRouteMatchRule> match,

  /// http route name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<GatewayDestination, Map<String, dynamic>>(
            destination,
            (value) => value.toMap(),
          ),
      'match':
          pulumi.Input.mapInputValue<HttpRouteMatchRule, Map<String, dynamic>>(
            match,
            (value) => value.toMap(),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        GatewayDestination.fromMap,
      ),
      match: pulumi.decodeObjectInput(map['match'], HttpRouteMatchRule.fromMap),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
