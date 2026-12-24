// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_route_route_action_response_networkservices_v1beta1.dart';
import 'grpc_route_route_match_response_networkservices_v1beta1.dart';

/// Describes how to route traffic.
class const GrpcRouteRouteRuleResponseNetworkservicesV1beta1({
  /// A detailed rule defining how to route traffic. This field is required.
  required final pulumi.Input<
    GrpcRouteRouteActionResponseNetworkservicesV1beta1
  >
  action,

  /// Optional. Matches define conditions used for matching the rule against incoming gRPC requests. Each match is independent, i.e. this rule will be matched if ANY one of the matches is satisfied. If no matches field is specified, this rule will unconditionally match traffic.
  required final pulumi.Input<
    List<GrpcRouteRouteMatchResponseNetworkservicesV1beta1>
  >
  matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            GrpcRouteRouteActionResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'matches':
          pulumi.Input.mapInputValue<
            List<GrpcRouteRouteMatchResponseNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GrpcRouteRouteMatchResponseNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        GrpcRouteRouteActionResponseNetworkservicesV1beta1.fromMap,
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GrpcRouteRouteMatchResponseNetworkservicesV1beta1.fromMap,
        ),
      ),
    );
  }
}
