// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnGatewayConnectionRoutingPropagatedRouteTable({
  /// A list of labels to assign to this route table.
  final pulumi.Input<List<String>?>? labels,

  /// A list of Route Table IDs to associated with this VPN Gateway Connection.
  required final pulumi.Input<List<String>> routeTableIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': ?labels, 'routeTableIds': routeTableIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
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
