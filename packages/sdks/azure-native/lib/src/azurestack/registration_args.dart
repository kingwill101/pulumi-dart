// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestack_registration_args_doc}
/// The set of arguments for Registration.
/// {@endtemplate}
/// {@macro pulumi_azurestack_registration_args_doc}
class const RegistrationArgs({
  /// Location of the resource.
  final pulumi.Input<dynamic>? location,

  /// Name of the Azure Stack registration.
  final pulumi.Input<String?>? registrationName,

  /// The token identifying registered Azure Stack
  required final pulumi.Input<String> registrationToken,

  /// Name of the resource group.
  required final pulumi.Input<String> resourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'registrationName': ?registrationName,
      'registrationToken': registrationToken,
      'resourceGroup': resourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(map['location'], (value) => value),
      registrationName: pulumi.decodeOptionalInput(
        map['registrationName'],
        pulumi.decodeString,
      ),
      registrationToken: pulumi.decodeInput(
        map['registrationToken'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
