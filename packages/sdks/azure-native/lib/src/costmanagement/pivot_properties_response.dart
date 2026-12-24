// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Each pivot must contain a 'type' and 'name'.
class const PivotPropertiesResponse({
  /// Data field to show in view.
  final pulumi.Input<String?>? name,

  /// Data type to show in view.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
