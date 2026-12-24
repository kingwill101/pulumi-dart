// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Selects a key from a ConfigMap.
class const ConfigMapKeySelectorPatch({
  /// The key to select from the ConfigMap's Data field. Keys in the BinaryData field are not currently propagated to container env vars.
  final pulumi.Input<String?>? key,

  /// Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
  final pulumi.Input<String?>? name,

  /// Specify whether the ConfigMap or its key must be defined
  final pulumi.Input<bool?>? optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'name': ?name, 'optional': ?optional};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      optional: pulumi.decodeOptionalInput(map['optional'], pulumi.decodeBool),
    );
  }
}
