// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reservation_specific_reservation_instance_properties.dart';

class const ReservationSpecificReservation({
  /// (Output)
  /// Indicates how many instances are actually usable currently.
  final pulumi.Input<int?>? assuredCount,

  /// The number of resources that are allocated.
  required final pulumi.Input<int> count,

  /// (Output)
  /// How many instances are in use.
  final pulumi.Input<int?>? inUseCount,

  /// The instance properties for the reservation.
  /// Structure is documented below.
  final pulumi.Input<ReservationSpecificReservationInstanceProperties?>?
  instanceProperties,

  /// Specifies the instance template to create the reservation. If you use this field, you must exclude the
  /// instanceProperties field.
  final pulumi.Input<String?>? sourceInstanceTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assuredCount': ?assuredCount,
      'count': count,
      'inUseCount': ?inUseCount,
      'instanceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ReservationSpecificReservationInstanceProperties,
            Map<String, dynamic>
          >(instanceProperties, (value) => value.toMap()),
      'sourceInstanceTemplate': ?sourceInstanceTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assuredCount: pulumi.decodeOptionalInput(
        map['assuredCount'],
        pulumi.decodeInt,
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      inUseCount: pulumi.decodeOptionalInput(
        map['inUseCount'],
        pulumi.decodeInt,
      ),
      instanceProperties: pulumi.decodeOptionalObjectInput(
        map['instanceProperties'],
        ReservationSpecificReservationInstanceProperties.fromMap,
      ),
      sourceInstanceTemplate: pulumi.decodeOptionalInput(
        map['sourceInstanceTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
