// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PointToPointVpnGatewayConnectionConfigurationRoutePropagatedRouteTable({
  /// The list of Virtual Hub Route Table resource id which the routes will be propagated to.
  required final pulumi.Input<List<String>> ids,

  /// The list of labels to logically group Virtual Hub Route Tables which the routes will be propagated to.
  final pulumi.Input<List<String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ids': ids, 'labels': ?labels};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ids: pulumi.decodeInput(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
