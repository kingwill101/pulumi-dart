// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'static_route.dart';
import 'static_routes_config.dart';

/// List of routes that control routing from VirtualHub into a virtual network connection.
class const VnetRoute({
  /// List of all Static Routes.
  final pulumi.Input<List<StaticRoute>?>? staticRoutes,

  /// Configuration for static routes on this HubVnetConnection.
  final pulumi.Input<StaticRoutesConfig?>? staticRoutesConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'staticRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<StaticRoute>,
            List<Map<String, dynamic>>
          >(
            staticRoutes,
            (value) =>
                pulumi.Input.encodeList<StaticRoute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'staticRoutesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StaticRoutesConfig,
            Map<String, dynamic>
          >(staticRoutesConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      staticRoutes: pulumi.decodeOptionalInput(
        map['staticRoutes'],
        (value) => pulumi.decodeObjectList(value, StaticRoute.fromMap),
      ),
      staticRoutesConfig: pulumi.decodeOptionalObjectInput(
        map['staticRoutesConfig'],
        StaticRoutesConfig.fromMap,
      ),
    );
  }
}
