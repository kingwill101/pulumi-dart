// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_inventory_policy_definition_response.dart';

/// An object that wraps the blob inventory rule. Each rule is uniquely defined by name.
class const BlobInventoryPolicyRuleResponse({
  /// An object that defines the blob inventory policy rule.
  required final pulumi.Input<BlobInventoryPolicyDefinitionResponse> definition,

  /// Container name where blob inventory files are stored. Must be pre-created.
  required final pulumi.Input<String> destination,

  /// Rule is enabled when set to true.
  required final pulumi.Input<bool> enabled,

  /// A rule name can contain any combination of alpha numeric characters. Rule name is case-sensitive. It must be unique within a policy.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          pulumi.Input.mapInputValue<
            BlobInventoryPolicyDefinitionResponse,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'destination': destination,
      'enabled': enabled,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeObjectInput(
        map['definition'],
        BlobInventoryPolicyDefinitionResponse.fromMap,
      ),
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
