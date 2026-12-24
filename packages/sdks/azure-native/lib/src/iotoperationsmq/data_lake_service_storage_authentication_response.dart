// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_authentication_response.dart';

/// DataLake Service Storage authentication details. NOTE - Enum only one method is supported.
class const DataLakeServiceStorageAuthenticationResponse({
  /// Access token secret name.
  final pulumi.Input<String?>? accessTokenSecretName,

  /// Configuration for managed identity authentication.
  final pulumi.Input<ManagedIdentityAuthenticationResponse?>?
  systemAssignedManagedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenSecretName': ?accessTokenSecretName,
      'systemAssignedManagedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityAuthenticationResponse,
            Map<String, dynamic>
          >(systemAssignedManagedIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenSecretName: pulumi.decodeOptionalInput(
        map['accessTokenSecretName'],
        pulumi.decodeString,
      ),
      systemAssignedManagedIdentity: pulumi.decodeOptionalObjectInput(
        map['systemAssignedManagedIdentity'],
        ManagedIdentityAuthenticationResponse.fromMap,
      ),
    );
  }
}
