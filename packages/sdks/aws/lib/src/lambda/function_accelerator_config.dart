// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionAcceleratorConfig({
  /// Minimum accelerator (GPU) memory per execution environment, in GiB. The system provisions instances with at least this amount of accelerator memory. Valid values are `3`, `6`, `12`, `16`, `24`, and `48`.
  required final pulumi.Input<int> acceleratorMemorySize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'acceleratorMemorySize': acceleratorMemorySize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorMemorySize: pulumi.decodeInput(
        map['acceleratorMemorySize'],
        pulumi.decodeInt,
      ),
    );
  }
}
