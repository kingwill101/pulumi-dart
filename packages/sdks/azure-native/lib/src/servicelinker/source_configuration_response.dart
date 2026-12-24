// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A configuration item for source resource
class const SourceConfigurationResponse({
  /// The type of setting
  required final pulumi.Input<String> configType,

  /// Descriptive information for the configuration
  final pulumi.Input<String?>? description,

  /// The identity for key vault reference, system or user-assigned managed identity ID
  final pulumi.Input<String?>? keyVaultReferenceIdentity,

  /// The name of setting.
  final pulumi.Input<String?>? name,

  /// The value of setting
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configType': configType,
      'description': ?description,
      'keyVaultReferenceIdentity': ?keyVaultReferenceIdentity,
      'name': ?name,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configType: pulumi.decodeInput(map['configType'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      keyVaultReferenceIdentity: pulumi.decodeOptionalInput(
        map['keyVaultReferenceIdentity'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
