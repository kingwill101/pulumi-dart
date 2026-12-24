// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceVdpa({
  /// Defines the specific vDPA device used for the network interface, facilitating optimized data paths.
  final pulumi.Input<String?>? device,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'device': ?device};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      device: pulumi.decodeOptionalInput(map['device'], pulumi.decodeString),
    );
  }
}
