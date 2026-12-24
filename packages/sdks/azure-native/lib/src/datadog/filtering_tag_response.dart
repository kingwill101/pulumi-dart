// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a filtering tag. Filtering tags are used for capturing resources and include/exclude them from being monitored.
class const FilteringTagResponse({
  /// Valid actions for a filtering tag. Exclusion takes priority over inclusion.
  final pulumi.Input<String?>? action,

  /// The name (also known as the key) of the tag.
  final pulumi.Input<String?>? name,

  /// The value of the tag.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'name': ?name, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
