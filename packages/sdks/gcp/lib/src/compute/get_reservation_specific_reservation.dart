// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_reservation_specific_reservation_instance_property.dart';

class const GetReservationSpecificReservation({
  /// Indicates how many instances are actually usable currently.
  required final pulumi.Input<int> assuredCount,

  /// The number of resources that are allocated.
  required final pulumi.Input<int> count,

  /// How many instances are in use.
  required final pulumi.Input<int> inUseCount,

  /// The instance properties for the reservation.
  required final pulumi.Input<
    List<GetReservationSpecificReservationInstanceProperty>
  >
  instanceProperties,

  /// Specifies the instance template to create the reservation. If you use this field, you must exclude the
  /// instanceProperties field.
  required final pulumi.Input<String> sourceInstanceTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assuredCount': assuredCount,
      'count': count,
      'inUseCount': inUseCount,
      'instanceProperties':
          pulumi.Input.mapInputValue<
            List<GetReservationSpecificReservationInstanceProperty>,
            List<Map<String, dynamic>>
          >(
            instanceProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetReservationSpecificReservationInstanceProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceInstanceTemplate': sourceInstanceTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assuredCount: pulumi.decodeInput(map['assuredCount'], pulumi.decodeInt),
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      inUseCount: pulumi.decodeInput(map['inUseCount'], pulumi.decodeInt),
      instanceProperties: pulumi.decodeInput(
        map['instanceProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationSpecificReservationInstanceProperty.fromMap,
        ),
      ),
      sourceInstanceTemplate: pulumi.decodeInput(
        map['sourceInstanceTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
