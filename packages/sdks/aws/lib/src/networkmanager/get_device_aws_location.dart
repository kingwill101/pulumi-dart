// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDeviceAwsLocation({
  /// ARN of the subnet that the device is located in.
  required final pulumi.Input<String> subnetArn,

  /// Zone that the device is located in.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetArn': subnetArn, 'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetArn: pulumi.decodeInput(map['subnetArn'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
