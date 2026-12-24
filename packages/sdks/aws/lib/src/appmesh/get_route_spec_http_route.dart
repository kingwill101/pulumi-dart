// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_http_route_action.dart';
import 'get_route_spec_http_route_match.dart';
import 'get_route_spec_http_route_retry_policy.dart';
import 'get_route_spec_http_route_timeout.dart';

class const GetRouteSpecHttpRoute({
  required final pulumi.Input<List<GetRouteSpecHttpRouteAction>> actions,
  required final pulumi.Input<List<GetRouteSpecHttpRouteMatch>> matches,
  required final pulumi.Input<List<GetRouteSpecHttpRouteRetryPolicy>>
  retryPolicies,
  required final pulumi.Input<List<GetRouteSpecHttpRouteTimeout>> timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttpRouteAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttpRouteAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttpRouteMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttpRouteMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retryPolicies':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttpRouteRetryPolicy>,
            List<Map<String, dynamic>>
          >(
            retryPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttpRouteRetryPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttpRouteTimeout>,
            List<Map<String, dynamic>>
          >(
            timeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttpRouteTimeout,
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
            pulumi.decodeObjectList(value, GetRouteSpecHttpRouteAction.fromMap),
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteSpecHttpRouteMatch.fromMap),
      ),
      retryPolicies: pulumi.decodeInput(
        map['retryPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttpRouteRetryPolicy.fromMap,
        ),
      ),
      timeouts: pulumi.decodeInput(
        map['timeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttpRouteTimeout.fromMap,
        ),
      ),
    );
  }
}
