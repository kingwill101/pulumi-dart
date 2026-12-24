// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualHubConnectionRoutingPropagatedRouteTable({
  /// The list of labels assigned to this route table.
  required final pulumi.Input<List<String>> labels,

  /// A list of Route Table IDs associated with this Virtual Hub Connection.
  required final pulumi.Input<List<String>> routeTableIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': labels, 'routeTableIds': routeTableIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routeTableIds: pulumi.decodeInput(
        map['routeTableIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
