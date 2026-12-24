// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Active
class const ActiveModelResponse({
  /// When true, StackSets performs non-conflicting operations concurrently and queues conflicting operations. After conflicting operations finish, StackSets starts queued operations in request order.
  final pulumi.Input<bool?>? active,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'active': ?active};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
    );
  }
}
