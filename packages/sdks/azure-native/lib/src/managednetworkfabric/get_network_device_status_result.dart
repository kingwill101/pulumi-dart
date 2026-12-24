// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkDeviceStatus.
class const GetNetworkDeviceStatusResult({
  /// Primary or Secondary power end.
  final String? operationalStatus,

  /// On or Off power cycle state.
  final String? powerCycleState,

  /// The serial number of the device
  final String? serialNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationalStatus': ?operationalStatus,
      'powerCycleState': ?powerCycleState,
      'serialNumber': ?serialNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationalStatus: pulumi.decodeOptional(
        map['operationalStatus'],
        pulumi.decodeString,
      ),
      powerCycleState: pulumi.decodeOptional(
        map['powerCycleState'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
