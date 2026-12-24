// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_template_reservation_affinity_specific_reservation.dart';

class const InstanceTemplateReservationAffinity({
  /// Specifies the label selector for the reservation to use..
  /// Structure is documented below.
  final pulumi.Input<InstanceTemplateReservationAffinitySpecificReservation?>?
  specificReservation,

  /// The type of reservation from which this instance can consume resources.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specificReservation':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceTemplateReservationAffinitySpecificReservation,
            Map<String, dynamic>
          >(specificReservation, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specificReservation: pulumi.decodeOptionalObjectInput(
        map['specificReservation'],
        InstanceTemplateReservationAffinitySpecificReservation.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
