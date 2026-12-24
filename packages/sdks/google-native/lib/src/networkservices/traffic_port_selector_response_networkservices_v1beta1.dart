// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification of a port-based selector.
class const TrafficPortSelectorResponseNetworkservicesV1beta1({
  /// Optional. A list of ports. Can be port numbers or port range (example, [80-90] specifies all ports from 80 to 90, including 80 and 90) or named ports or * to specify all ports. If the list is empty, all ports are selected.
  required final pulumi.Input<List<String>> ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ports': ports};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
