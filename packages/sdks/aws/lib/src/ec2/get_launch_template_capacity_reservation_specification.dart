// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_launch_template_capacity_reservation_specification_capacity_reservation_target.dart';

class const GetLaunchTemplateCapacityReservationSpecification({
  required final pulumi.Input<String> capacityReservationPreference,
  required final pulumi.Input<
    List<
      GetLaunchTemplateCapacityReservationSpecificationCapacityReservationTarget
    >
  >
  capacityReservationTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationPreference': capacityReservationPreference,
      'capacityReservationTargets':
          pulumi.Input.mapInputValue<
            List<
              GetLaunchTemplateCapacityReservationSpecificationCapacityReservationTarget
            >,
            List<Map<String, dynamic>>
          >(
            capacityReservationTargets,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateCapacityReservationSpecificationCapacityReservationTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationPreference: pulumi.decodeInput(
        map['capacityReservationPreference'],
        pulumi.decodeString,
      ),
      capacityReservationTargets: pulumi.decodeInput(
        map['capacityReservationTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateCapacityReservationSpecificationCapacityReservationTarget
              .fromMap,
        ),
      ),
    );
  }
}
