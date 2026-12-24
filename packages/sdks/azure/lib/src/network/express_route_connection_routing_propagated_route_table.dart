// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExpressRouteConnectionRoutingPropagatedRouteTable({
  /// The list of labels to logically group route tables.
  final pulumi.Input<List<String>?>? labels,

  /// A list of IDs of the Virtual Hub Route Table to propagate routes from Express Route Connection to the route table.
  final pulumi.Input<List<String>?>? routeTableIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'routeTableIds': ?routeTableIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routeTableIds: pulumi.decodeOptionalInput(
        map['routeTableIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
