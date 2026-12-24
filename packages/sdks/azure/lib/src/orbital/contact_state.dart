// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Contact resources.
class const ContactState({
  /// ID of the orbital contact profile. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? contactProfileId,

  /// Name of the Azure ground station. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? groundStationName,

  /// The name of the Contact. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Reservation end time of the Contact. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? reservationEndTime,

  /// Reservation start time of the Contact. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? reservationStartTime,

  /// The ID of the spacecraft which the contact will be made to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? spacecraftId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactProfileId': ?contactProfileId,
      'groundStationName': ?groundStationName,
      'name': ?name,
      'reservationEndTime': ?reservationEndTime,
      'reservationStartTime': ?reservationStartTime,
      'spacecraftId': ?spacecraftId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactProfileId: pulumi.decodeOptionalInput(
        map['contactProfileId'],
        pulumi.decodeString,
      ),
      groundStationName: pulumi.decodeOptionalInput(
        map['groundStationName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      reservationEndTime: pulumi.decodeOptionalInput(
        map['reservationEndTime'],
        pulumi.decodeString,
      ),
      reservationStartTime: pulumi.decodeOptionalInput(
        map['reservationStartTime'],
        pulumi.decodeString,
      ),
      spacecraftId: pulumi.decodeOptionalInput(
        map['spacecraftId'],
        pulumi.decodeString,
      ),
    );
  }
}
