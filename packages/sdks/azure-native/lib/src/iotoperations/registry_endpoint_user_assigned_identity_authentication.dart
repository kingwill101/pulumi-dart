// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_endpoint_user_assigned_managed_identity_settings.dart';

/// User assigned identity authentication
class const RegistryEndpointUserAssignedIdentityAuthentication({
  /// The authentication method.
  /// Expected value is 'UserAssignedManagedIdentity'.
  required final pulumi.Input<String> method,

  /// User assigned managed identity properties
  required final pulumi.Input<
    RegistryEndpointUserAssignedManagedIdentitySettings
  >
  userAssignedManagedIdentitySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': method,
      'userAssignedManagedIdentitySettings':
          pulumi.Input.mapInputValue<
            RegistryEndpointUserAssignedManagedIdentitySettings,
            Map<String, dynamic>
          >(userAssignedManagedIdentitySettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      userAssignedManagedIdentitySettings: pulumi.decodeObjectInput(
        map['userAssignedManagedIdentitySettings'],
        RegistryEndpointUserAssignedManagedIdentitySettings.fromMap,
      ),
    );
  }
}
