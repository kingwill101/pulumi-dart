// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InventorySchedule({
  /// How frequently inventory results are produced. Valid values: `Daily`, `Weekly`.
  required final pulumi.Input<String> frequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'frequency': frequency};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
    );
  }
}
