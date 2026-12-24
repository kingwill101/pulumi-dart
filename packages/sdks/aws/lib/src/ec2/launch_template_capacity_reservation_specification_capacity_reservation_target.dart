// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchTemplateCapacityReservationSpecificationCapacityReservationTarget({
  /// The ID of the Capacity Reservation in which to run the instance.
  final pulumi.Input<String?>? capacityReservationId,

  /// The ARN of the Capacity Reservation resource group in which to run the instance.
  final pulumi.Input<String?>? capacityReservationResourceGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationId': ?capacityReservationId,
      'capacityReservationResourceGroupArn':
          ?capacityReservationResourceGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationId: pulumi.decodeOptionalInput(
        map['capacityReservationId'],
        pulumi.decodeString,
      ),
      capacityReservationResourceGroupArn: pulumi.decodeOptionalInput(
        map['capacityReservationResourceGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
