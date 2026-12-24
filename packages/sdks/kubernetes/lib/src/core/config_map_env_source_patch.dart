// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ConfigMapEnvSource selects a ConfigMap to populate the environment variables with.
///
/// The contents of the target ConfigMap's Data field will represent the key-value pairs as environment variables. Keys in the BinaryData field are not currently propagated to container env vars.
class const ConfigMapEnvSourcePatch({
  /// Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
  final pulumi.Input<String?>? name,

  /// Specify whether the ConfigMap must be defined
  final pulumi.Input<bool?>? optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'optional': ?optional};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      optional: pulumi.decodeOptionalInput(map['optional'], pulumi.decodeBool),
    );
  }
}
