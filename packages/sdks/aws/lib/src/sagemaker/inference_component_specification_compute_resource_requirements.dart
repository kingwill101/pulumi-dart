// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InferenceComponentSpecificationComputeResourceRequirements({
  /// Maximum MB of memory to allocate to run a model. Minimum value of `128`.
  final pulumi.Input<int?>? maxMemoryRequiredInMb,

  /// Minimum MB of memory to allocate to run a model. Minimum value of `128`.
  required final pulumi.Input<int> minMemoryRequiredInMb,

  /// Number of accelerators (GPUs or AWS Inferentia) to allocate. Minimum value of `1`.
  final pulumi.Input<double?>? numberOfAcceleratorDevicesRequired,

  /// Number of CPU cores to allocate. Minimum value of `0.25`.
  final pulumi.Input<double?>? numberOfCpuCoresRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxMemoryRequiredInMb': ?maxMemoryRequiredInMb,
      'minMemoryRequiredInMb': minMemoryRequiredInMb,
      'numberOfAcceleratorDevicesRequired': ?numberOfAcceleratorDevicesRequired,
      'numberOfCpuCoresRequired': ?numberOfCpuCoresRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxMemoryRequiredInMb: pulumi.decodeOptionalInput(
        map['maxMemoryRequiredInMb'],
        pulumi.decodeInt,
      ),
      minMemoryRequiredInMb: pulumi.decodeInput(
        map['minMemoryRequiredInMb'],
        pulumi.decodeInt,
      ),
      numberOfAcceleratorDevicesRequired: pulumi.decodeOptionalInput(
        map['numberOfAcceleratorDevicesRequired'],
        pulumi.decodeNumber,
      ),
      numberOfCpuCoresRequired: pulumi.decodeOptionalInput(
        map['numberOfCpuCoresRequired'],
        pulumi.decodeNumber,
      ),
    );
  }
}
