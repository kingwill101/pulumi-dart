// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// describe the properties of a security assessment object reference (by key)
class const AssignedComponentItemResponse({
  /// unique key to a security assessment object
  final pulumi.Input<String?>? key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
    );
  }
}
