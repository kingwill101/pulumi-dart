// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeviceAwsLocation({
  /// ARN of the subnet that the device is located in.
  final pulumi.Input<String?>? subnetArn,

  /// Zone that the device is located in. Specify the ID of an Availability Zone, Local Zone, Wavelength Zone, or an Outpost.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetArn': ?subnetArn, 'zone': ?zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetArn: pulumi.decodeOptionalInput(
        map['subnetArn'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
