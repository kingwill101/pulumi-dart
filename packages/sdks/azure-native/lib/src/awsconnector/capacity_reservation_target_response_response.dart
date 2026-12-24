// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of CapacityReservationTargetResponse
class const CapacityReservationTargetResponseResponse({
  /// &lt;p&gt;The ID of the targeted Capacity Reservation.&lt;/p&gt;
  final pulumi.Input<String?>? capacityReservationId,

  /// &lt;p&gt;The ARN of the targeted Capacity Reservation group.&lt;/p&gt;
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
