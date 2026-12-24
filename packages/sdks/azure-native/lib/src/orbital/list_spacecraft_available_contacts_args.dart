// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_parameters_contact_profile.dart';

/// {@template pulumi_orbital_list_spacecraft_available_contacts_args_doc}
/// Arguments for listSpacecraftAvailableContacts.
/// {@endtemplate}
/// {@macro pulumi_orbital_list_spacecraft_available_contacts_args_doc}
class const ListSpacecraftAvailableContactsArgs({
  /// The reference to the contact profile resource.
  required final pulumi.Input<ContactParametersContactProfile> contactProfile,

  /// End time of a contact (ISO 8601 UTC standard).
  required final pulumi.Input<String> endTime,

  /// Name of Azure Ground Station.
  required final pulumi.Input<String> groundStationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Spacecraft ID.
  required final pulumi.Input<String> spacecraftName,

  /// Start time of a contact (ISO 8601 UTC standard).
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactProfile':
          pulumi.Input.mapInputValue<
            ContactParametersContactProfile,
            Map<String, dynamic>
          >(contactProfile, (value) => value.toMap()),
      'endTime': endTime,
      'groundStationName': groundStationName,
      'resourceGroupName': resourceGroupName,
      'spacecraftName': spacecraftName,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactProfile: pulumi.decodeObjectInput(
        map['contactProfile'],
        ContactParametersContactProfile.fromMap,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      groundStationName: pulumi.decodeInput(
        map['groundStationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spacecraftName: pulumi.decodeInput(
        map['spacecraftName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
