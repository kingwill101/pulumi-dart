// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_route_rule_action.dart';
import 'grpc_route_rule_match.dart';

class const GrpcRouteRule({
  /// Required. A detailed rule defining how to route traffic.
  /// Structure is documented below.
  final pulumi.Input<GrpcRouteRuleAction?>? action,

  /// Matches define conditions used for matching the rule against incoming gRPC requests.
  /// Structure is documented below.
  final pulumi.Input<List<GrpcRouteRuleMatch>?>? matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            GrpcRouteRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'matches':
          ?pulumi.Input.mapOptionalInputValue<
            List<GrpcRouteRuleMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GrpcRouteRuleMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        GrpcRouteRuleAction.fromMap,
      ),
      matches: pulumi.decodeOptionalInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(value, GrpcRouteRuleMatch.fromMap),
      ),
    );
  }
}
