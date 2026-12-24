// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route.dart';

/// Route table resource.
class const RouteTable({
  /// Collection of routes contained within a route table.
  final pulumi.Input<List<Route>?>? routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Route>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) => pulumi.Input.encodeList<Route, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, Route.fromMap),
      ),
    );
  }
}
