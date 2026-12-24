// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLocationZoneMapping({
  /// The logical zone id for the availability zone
  required final pulumi.Input<String> logicalZone,

  /// The fully qualified physical zone id of availability zone to which logical zone id is mapped to
  required final pulumi.Input<String> physicalZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logicalZone': logicalZone,
      'physicalZone': physicalZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logicalZone: pulumi.decodeInput(map['logicalZone'], pulumi.decodeString),
      physicalZone: pulumi.decodeInput(
        map['physicalZone'],
        pulumi.decodeString,
      ),
    );
  }
}
