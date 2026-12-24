// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetSku({
  /// Specifies the number of virtual machines in the scale set.
  required final pulumi.Input<int> capacity,

  /// Specifies the size of virtual machines in a scale set.
  required final pulumi.Input<String> name,

  /// Specifies the tier of virtual machines in a scale set. Possible values, `standard` or `basic`.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': capacity, 'name': name, 'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
