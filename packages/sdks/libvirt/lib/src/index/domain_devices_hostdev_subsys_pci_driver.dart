// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesHostdevSubsysPciDriver({
  final pulumi.Input<String?>? iommuFd,

  /// Specifies the model of the driver being used for the PCI subsystem device.
  final pulumi.Input<String?>? model,

  /// Sets the name of the driver associated with the PCI subsystem device.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iommuFd': ?iommuFd,
      'model': ?model,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iommuFd: pulumi.decodeOptionalInput(map['iommuFd'], pulumi.decodeString),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
