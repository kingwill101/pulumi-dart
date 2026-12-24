// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityTaskInstancePool({
  /// Number of instances of `instanceType` that should be present after the task completes. Must be at least `1`. Changing this value forces a new resource.
  required final pulumi.Input<int> count,

  /// Instance type for this pool entry. Must be an instance type supported by the target Outpost. Changing this value forces a new resource.
  required final pulumi.Input<String> instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'instanceType': instanceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
