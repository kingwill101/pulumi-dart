// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesVsockCid({
  /// Defines the address attribute for the CID of the vsock device.
  final pulumi.Input<String?>? address,

  /// Indicates whether the CID is automatically assigned for the vsock device.
  final pulumi.Input<String?>? auto,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address, 'auto': ?auto};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      auto: pulumi.decodeOptionalInput(map['auto'], pulumi.decodeString),
    );
  }
}
