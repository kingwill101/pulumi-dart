// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// The parameters of a capacity reservation Profile.
class const CapacityReservationProfile({
  /// Specifies the capacity reservation group resource id that should be used for
  /// allocating the virtual machine or scaleset vm instances provided enough
  /// capacity has been reserved. Please refer to https://aka.ms/CapacityReservation
  /// for more details.
  final pulumi.Input<SubResource?>? capacityReservationGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationGroup':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(capacityReservationGroup, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationGroup: pulumi.decodeOptionalObjectInput(
        map['capacityReservationGroup'],
        SubResource.fromMap,
      ),
    );
  }
}
