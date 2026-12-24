// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_endpoint_system_assigned_managed_identity_settings_response.dart';

/// System assigned identity authentication
class const RegistryEndpointSystemAssignedIdentityAuthenticationResponse({
  /// The authentication method.
  /// Expected value is 'SystemAssignedManagedIdentity'.
  required final pulumi.Input<String> method,

  /// System assigned managed identity properties
  required final pulumi.Input<
    RegistryEndpointSystemAssignedManagedIdentitySettingsResponse
  >
  systemAssignedManagedIdentitySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': method,
      'systemAssignedManagedIdentitySettings':
          pulumi.Input.mapInputValue<
            RegistryEndpointSystemAssignedManagedIdentitySettingsResponse,
            Map<String, dynamic>
          >(systemAssignedManagedIdentitySettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      systemAssignedManagedIdentitySettings: pulumi.decodeObjectInput(
        map['systemAssignedManagedIdentitySettings'],
        RegistryEndpointSystemAssignedManagedIdentitySettingsResponse.fromMap,
      ),
    );
  }
}
