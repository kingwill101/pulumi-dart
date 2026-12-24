// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GPUDriverInstallationConfig specifies the version of GPU driver to be auto installed.
class const GPUDriverInstallationConfigResponseContainerV1beta1({
  /// Mode for how the GPU driver is installed.
  required final pulumi.Input<String> gpuDriverVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gpuDriverVersion': gpuDriverVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gpuDriverVersion: pulumi.decodeInput(
        map['gpuDriverVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
