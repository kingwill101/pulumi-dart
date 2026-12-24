// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ObjectFieldSelector selects an APIVersioned field of an object.
class const ObjectFieldSelector({
  /// Version of the schema the FieldPath is written in terms of, defaults to "v1".
  final pulumi.Input<String?>? apiVersion,

  /// Path of the field to select in the specified API version.
  required final pulumi.Input<String> fieldPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiVersion': ?apiVersion, 'fieldPath': fieldPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      fieldPath: pulumi.decodeInput(map['fieldPath'], pulumi.decodeString),
    );
  }
}
