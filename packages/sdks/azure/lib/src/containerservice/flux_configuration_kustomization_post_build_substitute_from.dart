// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FluxConfigurationKustomizationPostBuildSubstituteFrom({
  /// Specifies the source kind to hold the variables to be used in substitution. Possible values are `ConfigMap` and `Secret`.
  required final pulumi.Input<String> kind,

  /// Specifies the name of the ConfigMap/Secret that holds the variables to be used in substitution.
  required final pulumi.Input<String> name,

  /// Whether to proceed without ConfigMap/Secret if it is not present. Defaults to `false`.
  final pulumi.Input<bool?>? optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': kind, 'name': name, 'optional': ?optional};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      optional: pulumi.decodeOptionalInput(map['optional'], pulumi.decodeBool),
    );
  }
}
