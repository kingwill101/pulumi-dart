// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateCapacityReservationSpecificationCapacityReservationTarget({
  required final pulumi.Input<String> capacityReservationId,
  required final pulumi.Input<String> capacityReservationResourceGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationId': capacityReservationId,
      'capacityReservationResourceGroupArn':
          capacityReservationResourceGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationId: pulumi.decodeInput(
        map['capacityReservationId'],
        pulumi.decodeString,
      ),
      capacityReservationResourceGroupArn: pulumi.decodeInput(
        map['capacityReservationResourceGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
