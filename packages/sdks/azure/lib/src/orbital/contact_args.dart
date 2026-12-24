// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_orbital_contact_contact_args_doc}
/// The set of arguments for Contact.
/// {@endtemplate}
/// {@macro pulumi_orbital_contact_contact_args_doc}
class const ContactArgs({
  /// ID of the orbital contact profile. Changing this forces a new resource to be created.
  required final pulumi.Input<String> contactProfileId,

  /// Name of the Azure ground station. Changing this forces a new resource to be created.
  required final pulumi.Input<String> groundStationName,

  /// The name of the Contact. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Reservation end time of the Contact. Changing this forces a new resource to be created.
  required final pulumi.Input<String> reservationEndTime,

  /// Reservation start time of the Contact. Changing this forces a new resource to be created.
  required final pulumi.Input<String> reservationStartTime,

  /// The ID of the spacecraft which the contact will be made to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> spacecraftId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactProfileId': contactProfileId,
      'groundStationName': groundStationName,
      'name': ?name,
      'reservationEndTime': reservationEndTime,
      'reservationStartTime': reservationStartTime,
      'spacecraftId': spacecraftId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactProfileId: pulumi.decodeInput(
        map['contactProfileId'],
        pulumi.decodeString,
      ),
      groundStationName: pulumi.decodeInput(
        map['groundStationName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      reservationEndTime: pulumi.decodeInput(
        map['reservationEndTime'],
        pulumi.decodeString,
      ),
      reservationStartTime: pulumi.decodeInput(
        map['reservationStartTime'],
        pulumi.decodeString,
      ),
      spacecraftId: pulumi.decodeInput(
        map['spacecraftId'],
        pulumi.decodeString,
      ),
    );
  }
}
