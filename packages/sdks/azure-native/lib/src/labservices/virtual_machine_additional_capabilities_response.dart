// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The additional capabilities for a lab VM.
class VirtualMachineAdditionalCapabilitiesResponse {
  /// Flag to pre-install dedicated GPU drivers.
  final pulumi.Input<String?>? installGpuDrivers;

  /// Creates a new [VirtualMachineAdditionalCapabilitiesResponse].
  /// [installGpuDrivers] Flag to pre-install dedicated GPU drivers.
  new({pulumi.Input<String?>? installGpuDrivers})
    : installGpuDrivers =
          installGpuDrivers ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'installGpuDrivers': ?installGpuDrivers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installGpuDrivers: pulumi.decodeOptionalInput(
        map['installGpuDrivers'],
        pulumi.decodeString,
      ),
    );
  }
}
