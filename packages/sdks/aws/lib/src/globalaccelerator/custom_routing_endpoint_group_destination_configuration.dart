// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomRoutingEndpointGroupDestinationConfiguration({
  /// First port, inclusive, in the range of ports for the endpoint group that is associated with a custom routing accelerator.
  required final pulumi.Input<int> fromPort,

  /// Protocol for the endpoint group that is associated with a custom routing accelerator. The protocol can be either `"TCP"` or `"UDP"`.
  required final pulumi.Input<List<String>> protocols,

  /// Last port, inclusive, in the range of ports for the endpoint group that is associated with a custom routing accelerator.
  required final pulumi.Input<int> toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fromPort': fromPort,
      'protocols': protocols,
      'toPort': toPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromPort: pulumi.decodeInput(map['fromPort'], pulumi.decodeInt),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      toPort: pulumi.decodeInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
