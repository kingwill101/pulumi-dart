// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_grpc_route_action.dart';
import 'get_route_spec_grpc_route_match.dart';
import 'get_route_spec_grpc_route_retry_policy.dart';
import 'get_route_spec_grpc_route_timeout.dart';

class const GetRouteSpecGrpcRoute({
  required final pulumi.Input<List<GetRouteSpecGrpcRouteAction>> actions,
  required final pulumi.Input<List<GetRouteSpecGrpcRouteMatch>> matches,
  required final pulumi.Input<List<GetRouteSpecGrpcRouteRetryPolicy>>
  retryPolicies,
  required final pulumi.Input<List<GetRouteSpecGrpcRouteTimeout>> timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retryPolicies':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteRetryPolicy>,
            List<Map<String, dynamic>>
          >(
            retryPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteRetryPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteTimeout>,
            List<Map<String, dynamic>>
          >(
            timeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteTimeout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteSpecGrpcRouteAction.fromMap),
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteSpecGrpcRouteMatch.fromMap),
      ),
      retryPolicies: pulumi.decodeInput(
        map['retryPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecGrpcRouteRetryPolicy.fromMap,
        ),
      ),
      timeouts: pulumi.decodeInput(
        map['timeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecGrpcRouteTimeout.fromMap,
        ),
      ),
    );
  }
}
