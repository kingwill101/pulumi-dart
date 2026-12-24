// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SqlAvailabilityGroupStaticIPListenerPropertiesResponseIpV4AddressesAndMasks({
  /// IPV4 address
  final pulumi.Input<String?>? ipAddress,

  /// IPV4 netmask
  final pulumi.Input<String?>? mask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ?ipAddress, 'mask': ?mask};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      mask: pulumi.decodeOptionalInput(map['mask'], pulumi.decodeString),
    );
  }
}
