// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A topology selector requirement is a selector that matches given label. This is an alpha feature and may change in the future.
class const TopologySelectorLabelRequirementPatch({
  /// The label key that the selector applies to.
  final pulumi.Input<String?>? key,

  /// An array of string values. One value must match the label to be selected. Each entry in Values is ORed.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'values': ?values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
