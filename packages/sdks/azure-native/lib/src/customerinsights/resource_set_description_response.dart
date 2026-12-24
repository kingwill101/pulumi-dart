// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource set description.
class const ResourceSetDescriptionResponse({
  /// The elements included in the set.
  final pulumi.Input<List<String>?>? elements,

  /// The elements that are not included in the set, in case elements contains '*' indicating 'all'.
  final pulumi.Input<List<String>?>? exceptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'elements': ?elements, 'exceptions': ?exceptions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elements: pulumi.decodeOptionalInput(
        map['elements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exceptions: pulumi.decodeOptionalInput(
        map['exceptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
