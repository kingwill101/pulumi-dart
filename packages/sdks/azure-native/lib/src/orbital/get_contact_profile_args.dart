// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_orbital_get_contact_profile_args_doc}
/// Arguments for getContactProfile.
/// {@endtemplate}
/// {@macro pulumi_orbital_get_contact_profile_args_doc}
class const GetContactProfileArgs({
  /// Contact Profile name.
  required final pulumi.Input<String> contactProfileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactProfileName': contactProfileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactProfileName: pulumi.decodeInput(
        map['contactProfileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
