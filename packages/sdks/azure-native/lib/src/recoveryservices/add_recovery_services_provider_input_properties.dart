// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_provider_input.dart';

/// The properties of an add provider request.
class const AddRecoveryServicesProviderInputProperties({
  /// The identity provider input for DRA authentication.
  required final pulumi.Input<IdentityProviderInput>
  authenticationIdentityInput,

  /// The Bios Id of the machine.
  final pulumi.Input<String?>? biosId,

  /// The identity provider input for data plane authentication.
  final pulumi.Input<IdentityProviderInput?>?
  dataPlaneAuthenticationIdentityInput,

  /// The Id of the machine where the provider is getting added.
  final pulumi.Input<String?>? machineId,

  /// The name of the machine where the provider is getting added.
  required final pulumi.Input<String> machineName,

  /// The identity provider input for resource access.
  required final pulumi.Input<IdentityProviderInput>
  resourceAccessIdentityInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationIdentityInput':
          pulumi.Input.mapInputValue<
            IdentityProviderInput,
            Map<String, dynamic>
          >(authenticationIdentityInput, (value) => value.toMap()),
      'biosId': ?biosId,
      'dataPlaneAuthenticationIdentityInput':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProviderInput,
            Map<String, dynamic>
          >(dataPlaneAuthenticationIdentityInput, (value) => value.toMap()),
      'machineId': ?machineId,
      'machineName': machineName,
      'resourceAccessIdentityInput':
          pulumi.Input.mapInputValue<
            IdentityProviderInput,
            Map<String, dynamic>
          >(resourceAccessIdentityInput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationIdentityInput: pulumi.decodeObjectInput(
        map['authenticationIdentityInput'],
        IdentityProviderInput.fromMap,
      ),
      biosId: pulumi.decodeOptionalInput(map['biosId'], pulumi.decodeString),
      dataPlaneAuthenticationIdentityInput: pulumi.decodeOptionalObjectInput(
        map['dataPlaneAuthenticationIdentityInput'],
        IdentityProviderInput.fromMap,
      ),
      machineId: pulumi.decodeOptionalInput(
        map['machineId'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      resourceAccessIdentityInput: pulumi.decodeObjectInput(
        map['resourceAccessIdentityInput'],
        IdentityProviderInput.fromMap,
      ),
    );
  }
}
