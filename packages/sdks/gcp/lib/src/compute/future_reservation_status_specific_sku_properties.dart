// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FutureReservationStatusSpecificSkuProperties({
  /// ID of the instance template used to populate the Future Reservation properties.
  final pulumi.Input<String?>? sourceInstanceTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceInstanceTemplateId': ?sourceInstanceTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceInstanceTemplateId: pulumi.decodeOptionalInput(
        map['sourceInstanceTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
