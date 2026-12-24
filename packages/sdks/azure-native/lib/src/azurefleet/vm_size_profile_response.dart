// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifications about a VM Size. This will also contain the corresponding rank and weight in future.
class const VmSizeProfileResponse({
  /// The Sku name (e.g. 'Standard_DS1_v2')
  required final pulumi.Input<String> name,

  /// The rank of the VM size. This is used with 'RegularPriorityAllocationStrategy.Prioritized'
  /// The lower the number, the higher the priority. Starting with 0.
  final pulumi.Input<int?>? rank,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'rank': ?rank};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeOptionalInput(map['rank'], pulumi.decodeInt),
    );
  }
}
