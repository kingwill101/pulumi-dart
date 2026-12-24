// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesShmemMsi({
  /// Enables or disables MSI for the shared memory device, controlling interrupt generation.
  final pulumi.Input<String?>? enabled,

  /// Configures the IO event file descriptor for MSI handling in the shared memory device.
  final pulumi.Input<String?>? ioEventFd,

  /// Sets the number of IRQ vectors available for the MSI configuration of the shared memory device.
  final pulumi.Input<double?>? vectors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'ioEventFd': ?ioEventFd,
      'vectors': ?vectors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeString),
      ioEventFd: pulumi.decodeOptionalInput(
        map['ioEventFd'],
        pulumi.decodeString,
      ),
      vectors: pulumi.decodeOptionalInput(map['vectors'], pulumi.decodeNumber),
    );
  }
}
