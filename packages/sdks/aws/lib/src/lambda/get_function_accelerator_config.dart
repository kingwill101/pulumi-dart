// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionAcceleratorConfig({
  /// Minimum accelerator (GPU) memory per execution environment, in GiB.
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
