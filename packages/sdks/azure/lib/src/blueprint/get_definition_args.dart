// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_blueprint_get_definition_get_definition_args_doc}
/// Arguments for getDefinition.
/// {@endtemplate}
/// {@macro pulumi_blueprint_get_definition_get_definition_args_doc}
class const GetDefinitionArgs({
  /// The name of the Blueprint.
  required final pulumi.Input<String> name,

  /// The ID of the Subscription or Management Group, as the scope at which the blueprint definition is stored.
  required final pulumi.Input<String> scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'scopeId': scopeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
    );
  }
}
