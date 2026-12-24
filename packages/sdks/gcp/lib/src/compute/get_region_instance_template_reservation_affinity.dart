// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_template_reservation_affinity_specific_reservation.dart';

class const GetRegionInstanceTemplateReservationAffinity({
  /// Specifies the label selector for the reservation to use.
  required final pulumi.Input<
    List<GetRegionInstanceTemplateReservationAffinitySpecificReservation>
  >
  specificReservations,

  /// The accelerator type resource to expose to this instance. E.g. `nvidia-tesla-k80`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specificReservations':
          pulumi.Input.mapInputValue<
            List<
              GetRegionInstanceTemplateReservationAffinitySpecificReservation
            >,
            List<Map<String, dynamic>>
          >(
            specificReservations,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionInstanceTemplateReservationAffinitySpecificReservation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specificReservations: pulumi.decodeInput(
        map['specificReservations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateReservationAffinitySpecificReservation
              .fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
