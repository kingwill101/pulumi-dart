// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_binding_managed_identity_profile_response.dart';
import 'identity_binding_oidc_issuer_profile_response.dart';

/// IdentityBinding properties.
class const IdentityBindingPropertiesResponse({
  /// Managed identity profile for the identity binding.
  required final pulumi.Input<IdentityBindingManagedIdentityProfileResponse>
  managedIdentity,

  /// The OIDC issuer URL of the IdentityBinding.
  required final pulumi.Input<IdentityBindingOidcIssuerProfileResponse>
  oidcIssuer,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedIdentity':
          pulumi.Input.mapInputValue<
            IdentityBindingManagedIdentityProfileResponse,
            Map<String, dynamic>
          >(managedIdentity, (value) => value.toMap()),
      'oidcIssuer':
          pulumi.Input.mapInputValue<
            IdentityBindingOidcIssuerProfileResponse,
            Map<String, dynamic>
          >(oidcIssuer, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedIdentity: pulumi.decodeObjectInput(
        map['managedIdentity'],
        IdentityBindingManagedIdentityProfileResponse.fromMap,
      ),
      oidcIssuer: pulumi.decodeObjectInput(
        map['oidcIssuer'],
        IdentityBindingOidcIssuerProfileResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
