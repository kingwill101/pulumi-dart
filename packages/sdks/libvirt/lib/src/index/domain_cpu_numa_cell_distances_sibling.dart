// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuNumaCellDistancesSibling({
  /// Sets the identifier for the sibling CPU, accommodating specific access configurations.
  required final pulumi.Input<double> id,

  /// Specifies the value for the distance metric of sibling CPUs within the NUMA cell.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeNumber),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
