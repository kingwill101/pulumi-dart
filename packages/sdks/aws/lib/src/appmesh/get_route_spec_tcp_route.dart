// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_tcp_route_action.dart';
import 'get_route_spec_tcp_route_match.dart';
import 'get_route_spec_tcp_route_timeout.dart';

class const GetRouteSpecTcpRoute({
  required final pulumi.Input<List<GetRouteSpecTcpRouteAction>> actions,
  required final pulumi.Input<List<GetRouteSpecTcpRouteMatch>> matches,
  required final pulumi.Input<List<GetRouteSpecTcpRouteTimeout>> timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecTcpRouteAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecTcpRouteAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecTcpRouteMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecTcpRouteMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecTcpRouteTimeout>,
            List<Map<String, dynamic>>
          >(
            timeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecTcpRouteTimeout,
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
            pulumi.decodeObjectList(value, GetRouteSpecTcpRouteAction.fromMap),
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteSpecTcpRouteMatch.fromMap),
      ),
      timeouts: pulumi.decodeInput(
        map['timeouts'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteSpecTcpRouteTimeout.fromMap),
      ),
    );
  }
}
