// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregate_route.dart';

/// List of IPv4 and IPv6 aggregate routes.
class const AggregateRouteConfiguration({
  /// List of IPv4 Route prefixes.
  final pulumi.Input<List<AggregateRoute>?>? ipv4Routes,

  /// List of Ipv6Routes prefixes.
  final pulumi.Input<List<AggregateRoute>?>? ipv6Routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4Routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AggregateRoute>,
            List<Map<String, dynamic>>
          >(
            ipv4Routes,
            (value) =>
                pulumi.Input.encodeList<AggregateRoute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ipv6Routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AggregateRoute>,
            List<Map<String, dynamic>>
          >(
            ipv6Routes,
            (value) =>
                pulumi.Input.encodeList<AggregateRoute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Routes: pulumi.decodeOptionalInput(
        map['ipv4Routes'],
        (value) => pulumi.decodeObjectList(value, AggregateRoute.fromMap),
      ),
      ipv6Routes: pulumi.decodeOptionalInput(
        map['ipv6Routes'],
        (value) => pulumi.decodeObjectList(value, AggregateRoute.fromMap),
      ),
    );
  }
}
