// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a component binding for a provider.
class const BindingPropertiesResponse({
  /// Configuration values for the binding.
  required final pulumi.Input<dynamic> config,

  /// Name of the provider.
  required final pulumi.Input<String> provider,

  /// Role that the provider binds to with the component.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': config,
      'provider': provider,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeInput(map['config'], (value) => value),
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
