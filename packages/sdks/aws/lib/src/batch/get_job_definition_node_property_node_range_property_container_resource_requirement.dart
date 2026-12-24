// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerResourceRequirement({
  /// Type of resource to assign to a container. The supported resources include `GPU`, `MEMORY`, and `VCPU`.
  required final pulumi.Input<String> type,

  /// Quantity of the specified resource to reserve for the container.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
