// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entra_identity_provider_properties.dart';

/// Defines a Microsoft Entra ID Mongo user.
class const EntraIdentityProvider({
  /// The Entra identity properties for the user.
  required final pulumi.Input<EntraIdentityProviderProperties> properties,

  /// Identity provider types that a a user identity can belong to.
  /// Expected value is 'MicrosoftEntraID'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            EntraIdentityProviderProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeObjectInput(
        map['properties'],
        EntraIdentityProviderProperties.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
