// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties to be set for the Future Reservation.
class const FutureReservationStatusSpecificSKUPropertiesResponseComputeBeta({
  /// ID of the instance template used to populate the Future Reservation properties.
  required final pulumi.Input<String> sourceInstanceTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceInstanceTemplateId': sourceInstanceTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceInstanceTemplateId: pulumi.decodeInput(
        map['sourceInstanceTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
