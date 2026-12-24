// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_hub_route_table_route.dart';

/// Input properties used for looking up and filtering VirtualHubRouteTable resources.
class const VirtualHubRouteTableState({
  /// List of labels associated with this route table.
  final pulumi.Input<List<String>?>? labels,

  /// The name which should be used for Virtual Hub Route Table. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `route` blocks as defined below.
  final pulumi.Input<List<VirtualHubRouteTableRoute>?>? routes,

  /// The ID of the Virtual Hub within which this route table should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'name': ?name,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualHubRouteTableRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualHubRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualHubId': ?virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualHubRouteTableRoute.fromMap),
      ),
      virtualHubId: pulumi.decodeOptionalInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
