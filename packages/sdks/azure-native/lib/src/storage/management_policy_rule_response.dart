// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_definition_response.dart';

/// An object that wraps the Lifecycle rule. Each rule is uniquely defined by name.
class const ManagementPolicyRuleResponse({
  /// An object that defines the Lifecycle rule.
  required final pulumi.Input<ManagementPolicyDefinitionResponse> definition,

  /// Rule is enabled if set to true.
  final pulumi.Input<bool?>? enabled,

  /// A rule name can contain any combination of alpha numeric characters. Rule name is case-sensitive. It must be unique within a policy.
  required final pulumi.Input<String> name,

  /// The valid value is Lifecycle
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          pulumi.Input.mapInputValue<
            ManagementPolicyDefinitionResponse,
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
        ManagementPolicyDefinitionResponse.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
