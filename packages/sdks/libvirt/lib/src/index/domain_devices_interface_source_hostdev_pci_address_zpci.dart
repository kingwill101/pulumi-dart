// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceHostdevPciAddressZpci({
  /// Sets the function identifier for the zPCI device's address.
  final pulumi.Input<double?>? fid,

  /// Defines the unique identifier for the zPCI address of the device.
  final pulumi.Input<double?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fid': ?fid, 'uid': ?uid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fid: pulumi.decodeOptionalInput(map['fid'], pulumi.decodeNumber),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeNumber),
    );
  }
}
