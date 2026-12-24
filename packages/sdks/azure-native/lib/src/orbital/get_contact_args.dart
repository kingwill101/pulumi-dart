// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_orbital_get_contact_args_doc}
/// Arguments for getContact.
/// {@endtemplate}
/// {@macro pulumi_orbital_get_contact_args_doc}
class const GetContactArgs({
  /// Contact name.
  required final pulumi.Input<String> contactName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Spacecraft ID.
  required final pulumi.Input<String> spacecraftName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactName': contactName,
      'resourceGroupName': resourceGroupName,
      'spacecraftName': spacecraftName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactName: pulumi.decodeInput(map['contactName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spacecraftName: pulumi.decodeInput(
        map['spacecraftName'],
        pulumi.decodeString,
      ),
    );
  }
}
