// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_reservation_preference_enum_value_response.dart';
import 'capacity_reservation_target_response_response.dart';

/// Definition of CapacityReservationSpecificationResponse
class const CapacityReservationSpecificationResponseResponse({
  /// &lt;p&gt;Describes the instance's Capacity Reservation preferences. Possible preferences include:&lt;/p&gt; &lt;ul&gt; &lt;li&gt; &lt;p&gt; &lt;code&gt;open&lt;/code&gt; - The instance can run in any &lt;code&gt;open&lt;/code&gt; Capacity Reservation that has matching attributes (instance type, platform, Availability Zone).&lt;/p&gt; &lt;/li&gt; &lt;li&gt; &lt;p&gt; &lt;code&gt;none&lt;/code&gt; - The instance avoids running in a Capacity Reservation even if one is available. The instance runs in On-Demand capacity.&lt;/p&gt; &lt;/li&gt; &lt;/ul&gt;
  final pulumi.Input<CapacityReservationPreferenceEnumValueResponse?>?
  capacityReservationPreference,

  /// &lt;p&gt;Information about the targeted Capacity Reservation or Capacity Reservation group.&lt;/p&gt;
  final pulumi.Input<CapacityReservationTargetResponseResponse?>?
  capacityReservationTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationPreference':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityReservationPreferenceEnumValueResponse,
            Map<String, dynamic>
          >(capacityReservationPreference, (value) => value.toMap()),
      'capacityReservationTarget':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityReservationTargetResponseResponse,
            Map<String, dynamic>
          >(capacityReservationTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationPreference: pulumi.decodeOptionalObjectInput(
        map['capacityReservationPreference'],
        CapacityReservationPreferenceEnumValueResponse.fromMap,
      ),
      capacityReservationTarget: pulumi.decodeOptionalObjectInput(
        map['capacityReservationTarget'],
        CapacityReservationTargetResponseResponse.fromMap,
      ),
    );
  }
}
