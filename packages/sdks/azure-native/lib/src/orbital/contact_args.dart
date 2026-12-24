// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contacts_properties_contact_profile.dart';

/// {@template pulumi_orbital_contact_args_doc}
/// The set of arguments for Contact.
/// {@endtemplate}
/// {@macro pulumi_orbital_contact_args_doc}
class const ContactArgs({
  /// Contact name.
  final pulumi.Input<String?>? contactName,

  /// The reference to the contact profile resource.
  required final pulumi.Input<ContactsPropertiesContactProfile> contactProfile,

  /// Azure Ground Station name.
  required final pulumi.Input<String> groundStationName,

  /// Reservation end time of a contact (ISO 8601 UTC standard).
  required final pulumi.Input<String> reservationEndTime,

  /// Reservation start time of a contact (ISO 8601 UTC standard).
  required final pulumi.Input<String> reservationStartTime,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Spacecraft ID.
  required final pulumi.Input<String> spacecraftName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactName': ?contactName,
      'contactProfile':
          pulumi.Input.mapInputValue<
            ContactsPropertiesContactProfile,
            Map<String, dynamic>
          >(contactProfile, (value) => value.toMap()),
      'groundStationName': groundStationName,
      'reservationEndTime': reservationEndTime,
      'reservationStartTime': reservationStartTime,
      'resourceGroupName': resourceGroupName,
      'spacecraftName': spacecraftName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactName: pulumi.decodeOptionalInput(
        map['contactName'],
        pulumi.decodeString,
      ),
      contactProfile: pulumi.decodeObjectInput(
        map['contactProfile'],
        ContactsPropertiesContactProfile.fromMap,
      ),
      groundStationName: pulumi.decodeInput(
        map['groundStationName'],
        pulumi.decodeString,
      ),
      reservationEndTime: pulumi.decodeInput(
        map['reservationEndTime'],
        pulumi.decodeString,
      ),
      reservationStartTime: pulumi.decodeInput(
        map['reservationStartTime'],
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
    );
  }
}
