// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotebookExecutionCustomEnvironmentSpecMachineSpec({
  /// The number of accelerators used by the runtime.
  final pulumi.Input<int?>? acceleratorCount,

  /// The type of hardware accelerator used by the runtime. If specified, acceleratorCount must also be specified.
  final pulumi.Input<String?>? acceleratorType,

  /// The Compute Engine machine type selected for the runtime.
  final pulumi.Input<String?>? machineType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': ?acceleratorCount,
      'acceleratorType': ?acceleratorType,
      'machineType': ?machineType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalInput(
        map['acceleratorCount'],
        pulumi.decodeInt,
      ),
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
    );
  }
}
