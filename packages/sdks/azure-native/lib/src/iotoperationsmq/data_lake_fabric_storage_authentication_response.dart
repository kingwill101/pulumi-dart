// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_authentication_response.dart';

/// DataLake Fabric Storage authentication details.
class const DataLakeFabricStorageAuthenticationResponse({
  /// Configuration for managed identity authentication.
  required final pulumi.Input<ManagedIdentityAuthenticationResponse>
  systemAssignedManagedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'systemAssignedManagedIdentity':
          pulumi.Input.mapInputValue<
            ManagedIdentityAuthenticationResponse,
            Map<String, dynamic>
          >(systemAssignedManagedIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      systemAssignedManagedIdentity: pulumi.decodeObjectInput(
        map['systemAssignedManagedIdentity'],
        ManagedIdentityAuthenticationResponse.fromMap,
      ),
    );
  }
}
