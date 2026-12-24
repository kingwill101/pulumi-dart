// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tcp_route_rule_action_destination.dart';

class const TcpRouteRuleAction({
  /// The destination services to which traffic should be forwarded. At least one destination service is required.
  /// Structure is documented below.
  final pulumi.Input<List<TcpRouteRuleActionDestination>?>? destinations,

  /// Specifies the idle timeout for the selected route. The idle timeout is defined as the period in which there are no bytes sent or received on either the upstream or downstream connection. If not set, the default idle timeout is 30 seconds. If set to 0s, the timeout will be disabled.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? idleTimeout,

  /// If true, Router will use the destination IP and port of the original connection as the destination of the request.
  final pulumi.Input<bool?>? originalDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TcpRouteRuleActionDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  TcpRouteRuleActionDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'idleTimeout': ?idleTimeout,
      'originalDestination': ?originalDestination,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          TcpRouteRuleActionDestination.fromMap,
        ),
      ),
      idleTimeout: pulumi.decodeOptionalInput(
        map['idleTimeout'],
        pulumi.decodeString,
      ),
      originalDestination: pulumi.decodeOptionalInput(
        map['originalDestination'],
        pulumi.decodeBool,
      ),
    );
  }
}
