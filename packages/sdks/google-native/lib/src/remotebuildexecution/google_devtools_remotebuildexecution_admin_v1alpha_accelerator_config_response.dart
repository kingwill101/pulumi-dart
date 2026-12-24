// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AcceleratorConfig defines the accelerator cards to attach to the VM.
class const GoogleDevtoolsRemotebuildexecutionAdminV1alphaAcceleratorConfigResponse({
  /// The number of guest accelerator cards exposed to each VM.
  required final pulumi.Input<String> acceleratorCount,

  /// The type of accelerator to attach to each VM, e.g. "nvidia-tesla-k80" for nVidia Tesla K80.
  required final pulumi.Input<String> acceleratorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': acceleratorCount,
      'acceleratorType': acceleratorType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeInput(
        map['acceleratorCount'],
        pulumi.decodeString,
      ),
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
    );
  }
}
