// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_definition.dart';

/// An object that wraps the Lifecycle rule. Each rule is uniquely defined by name.
class const ManagementPolicyRule({
  /// An object that defines the Lifecycle rule.
  required final pulumi.Input<ManagementPolicyDefinition> definition,

  /// Rule is enabled if set to true.
  final pulumi.Input<bool?>? enabled,

  /// A rule name can contain any combination of alpha numeric characters. Rule name is case-sensitive. It must be unique within a policy.
  required final pulumi.Input<String> name,

  /// The valid value is Lifecycle
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          pulumi.Input.mapInputValue<
            ManagementPolicyDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'enabled': ?enabled,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeObjectInput(
        map['definition'],
        ManagementPolicyDefinition.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
