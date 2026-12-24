// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_binding_managed_identity_profile.dart';

/// IdentityBinding properties.
class const IdentityBindingProperties({
  /// Managed identity profile for the identity binding.
  required final pulumi.Input<IdentityBindingManagedIdentityProfile>
  managedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedIdentity':
          pulumi.Input.mapInputValue<
            IdentityBindingManagedIdentityProfile,
            Map<String, dynamic>
          >(managedIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedIdentity: pulumi.decodeObjectInput(
        map['managedIdentity'],
        IdentityBindingManagedIdentityProfile.fromMap,
      ),
    );
  }
}
