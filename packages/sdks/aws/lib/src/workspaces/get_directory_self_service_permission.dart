// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDirectorySelfServicePermission({
  /// Whether WorkSpaces directory users can change the compute type (bundle) for their workspace.
  required final pulumi.Input<bool> changeComputeType,

  /// Whether WorkSpaces directory users can increase the volume size of the drives on their workspace.
  required final pulumi.Input<bool> increaseVolumeSize,

  /// Whether WorkSpaces directory users can rebuild the operating system of a workspace to its original state.
  required final pulumi.Input<bool> rebuildWorkspace,

  /// Whether WorkSpaces directory users can restart their workspace.
  required final pulumi.Input<bool> restartWorkspace,

  /// Whether WorkSpaces directory users can switch the running mode of their workspace.
  required final pulumi.Input<bool> switchRunningMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeComputeType': changeComputeType,
      'increaseVolumeSize': increaseVolumeSize,
      'rebuildWorkspace': rebuildWorkspace,
      'restartWorkspace': restartWorkspace,
      'switchRunningMode': switchRunningMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeComputeType: pulumi.decodeInput(
        map['changeComputeType'],
        pulumi.decodeBool,
      ),
      increaseVolumeSize: pulumi.decodeInput(
        map['increaseVolumeSize'],
        pulumi.decodeBool,
      ),
      rebuildWorkspace: pulumi.decodeInput(
        map['rebuildWorkspace'],
        pulumi.decodeBool,
      ),
      restartWorkspace: pulumi.decodeInput(
        map['restartWorkspace'],
        pulumi.decodeBool,
      ),
      switchRunningMode: pulumi.decodeInput(
        map['switchRunningMode'],
        pulumi.decodeBool,
      ),
    );
  }
}
