// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetFunctionAcceleratorConfig {
  /// Minimum accelerator (GPU) memory per execution environment, in GiB.
  final pulumi.Input<int> acceleratorMemorySize;

  /// Creates a new [GetFunctionAcceleratorConfig].
  /// [acceleratorMemorySize] Minimum accelerator (GPU) memory per execution environment, in GiB.
  const GetFunctionAcceleratorConfig({
    required this.acceleratorMemorySize,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorMemorySize': acceleratorMemorySize,
    };
  }

  factory GetFunctionAcceleratorConfig.fromMap(Map<String, dynamic> map) {
    return GetFunctionAcceleratorConfig(
      acceleratorMemorySize: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['acceleratorMemorySize'])),
    );
  }
}
