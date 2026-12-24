// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SelectableField specifies the JSON path of a field that may be used with field selectors.
class const SelectableFieldPatch({
  /// jsonPath is a simple JSON path which is evaluated against each custom resource to produce a field selector value. Only JSON paths without the array notation are allowed. Must point to a field of type string, boolean or integer. Types with enum values and strings with formats are allowed. If jsonPath refers to absent field in a resource, the jsonPath evaluates to an empty string. Must not point to metdata fields. Required.
  final pulumi.Input<String?>? jsonPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jsonPath': ?jsonPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonPath: pulumi.decodeOptionalInput(
        map['jsonPath'],
        pulumi.decodeString,
      ),
    );
  }
}
