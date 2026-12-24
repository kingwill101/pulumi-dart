// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_http2_route_action.dart';
import 'get_route_spec_http2_route_match.dart';
import 'get_route_spec_http2_route_retry_policy.dart';
import 'get_route_spec_http2_route_timeout.dart';

class const GetRouteSpecHttp2Route({
  required final pulumi.Input<List<GetRouteSpecHttp2RouteAction>> actions,
  required final pulumi.Input<List<GetRouteSpecHttp2RouteMatch>> matches,
  required final pulumi.Input<List<GetRouteSpecHttp2RouteRetryPolicy>>
  retryPolicies,
  required final pulumi.Input<List<GetRouteSpecHttp2RouteTimeout>> timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retryPolicies':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteRetryPolicy>,
            List<Map<String, dynamic>>
          >(
            retryPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteRetryPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteTimeout>,
            List<Map<String, dynamic>>
          >(
            timeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteTimeout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttp2RouteAction.fromMap,
        ),
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteSpecHttp2RouteMatch.fromMap),
      ),
      retryPolicies: pulumi.decodeInput(
        map['retryPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttp2RouteRetryPolicy.fromMap,
        ),
      ),
      timeouts: pulumi.decodeInput(
        map['timeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttp2RouteTimeout.fromMap,
        ),
      ),
    );
  }
}
