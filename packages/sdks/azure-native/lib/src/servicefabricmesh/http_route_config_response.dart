// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_destination_response.dart';
import 'http_route_match_rule_response.dart';

/// Describes the hostname properties for http routing.
class const HttpRouteConfigResponse({
  /// Describes destination endpoint for routing traffic.
  required final pulumi.Input<GatewayDestinationResponse> destination,

  /// Describes a rule for http route matching.
  required final pulumi.Input<HttpRouteMatchRuleResponse> match,

  /// http route name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            GatewayDestinationResponse,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'match':
          pulumi.Input.mapInputValue<
            HttpRouteMatchRuleResponse,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        GatewayDestinationResponse.fromMap,
      ),
      match: pulumi.decodeObjectInput(
        map['match'],
        HttpRouteMatchRuleResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
