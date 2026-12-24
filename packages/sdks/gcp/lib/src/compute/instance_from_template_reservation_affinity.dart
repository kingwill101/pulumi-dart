// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_from_template_reservation_affinity_specific_reservation.dart';

class const InstanceFromTemplateReservationAffinity({
  /// Specifies the label selector for the reservation to use.
  final pulumi.Input<
    InstanceFromTemplateReservationAffinitySpecificReservation?
  >?
  specificReservation,

  /// The type of reservation from which this instance can consume resources.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specificReservation':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateReservationAffinitySpecificReservation,
            Map<String, dynamic>
          >(specificReservation, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specificReservation: pulumi.decodeOptionalObjectInput(
        map['specificReservation'],
        InstanceFromTemplateReservationAffinitySpecificReservation.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
