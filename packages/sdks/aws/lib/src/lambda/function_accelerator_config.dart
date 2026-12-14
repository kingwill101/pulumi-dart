// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class FunctionAcceleratorConfig {
  /// Minimum accelerator (GPU) memory per execution environment, in GiB. The system provisions instances with at least this amount of accelerator memory. Valid values are `3`, `6`, `12`, `16`, `24`, and `48`.
  final pulumi.Input<int> acceleratorMemorySize;

  /// Creates a new [FunctionAcceleratorConfig].
  /// [acceleratorMemorySize] Minimum accelerator (GPU) memory per execution environment, in GiB. The system provisions instances with at least this amount of accelerator memory. Valid values are `3`, `6`, `12`, `16`, `24`, and `48`.
  const FunctionAcceleratorConfig({
    required this.acceleratorMemorySize,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorMemorySize': acceleratorMemorySize,
    };
  }

  factory FunctionAcceleratorConfig.fromMap(Map<String, dynamic> map) {
    return FunctionAcceleratorConfig(
      acceleratorMemorySize: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['acceleratorMemorySize'])),
    );
  }
}
