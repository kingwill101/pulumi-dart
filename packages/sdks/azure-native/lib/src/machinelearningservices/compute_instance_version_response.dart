// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Version of computeInstance.
class const ComputeInstanceVersionResponse({
  /// Runtime of compute instance.
  final pulumi.Input<String?>? runtime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'runtime': ?runtime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runtime: pulumi.decodeOptionalInput(map['runtime'], pulumi.decodeString),
    );
  }
}
