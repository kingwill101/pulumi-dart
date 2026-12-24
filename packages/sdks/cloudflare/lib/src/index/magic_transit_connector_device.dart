// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MagicTransitConnectorDevice({
  final pulumi.Input<String?>? id,

  /// Set to true to provision a license key for this connector. Only used during resource creation. This is a write-only field that will not be stored in state.
  final pulumi.Input<bool?>? provisionLicense,
  final pulumi.Input<String?>? serialNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'provisionLicense': ?provisionLicense,
      'serialNumber': ?serialNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      provisionLicense: pulumi.decodeOptionalInput(
        map['provisionLicense'],
        pulumi.decodeBool,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
