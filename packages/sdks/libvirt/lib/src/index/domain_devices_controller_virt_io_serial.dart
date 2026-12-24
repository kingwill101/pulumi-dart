// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesControllerVirtIoSerial({
  /// Specifies the number of ports available on the VirtIO serial controller device.
  final pulumi.Input<double?>? ports,

  /// Sets the number of vectors allocated for the VirtIO serial controller device.
  final pulumi.Input<double?>? vectors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ports': ?ports, 'vectors': ?vectors};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ports: pulumi.decodeOptionalInput(map['ports'], pulumi.decodeNumber),
      vectors: pulumi.decodeOptionalInput(map['vectors'], pulumi.decodeNumber),
    );
  }
}
