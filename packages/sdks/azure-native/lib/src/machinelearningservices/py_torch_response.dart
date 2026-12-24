// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PyTorch distribution configuration.
class const PyTorchResponse({
  /// Enum to determine the job distribution type.
  /// Expected value is 'PyTorch'.
  required final pulumi.Input<String> distributionType,

  /// Number of processes per node.
  final pulumi.Input<int?>? processCountPerInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionType': distributionType,
      'processCountPerInstance': ?processCountPerInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionType: pulumi.decodeInput(
        map['distributionType'],
        pulumi.decodeString,
      ),
      processCountPerInstance: pulumi.decodeOptionalInput(
        map['processCountPerInstance'],
        pulumi.decodeInt,
      ),
    );
  }
}
