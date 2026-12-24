// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_route_rule_action_destination.dart';

class const TlsRouteRuleAction({
  /// The destination to which traffic should be forwarded.
  /// Structure is documented below.
  final pulumi.Input<List<TlsRouteRuleActionDestination>?>? destinations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TlsRouteRuleActionDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  TlsRouteRuleActionDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsRouteRuleActionDestination.fromMap,
        ),
      ),
    );
  }
}
