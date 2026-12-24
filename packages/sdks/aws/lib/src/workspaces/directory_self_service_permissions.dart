// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DirectorySelfServicePermissions({
  /// Whether WorkSpaces directory users can change the compute type (bundle) for their workspace. Default `false`.
  final pulumi.Input<bool?>? changeComputeType,

  /// Whether WorkSpaces directory users can increase the volume size of the drives on their workspace. Default `false`.
  final pulumi.Input<bool?>? increaseVolumeSize,

  /// Whether WorkSpaces directory users can rebuild the operating system of a workspace to its original state. Default `false`.
  final pulumi.Input<bool?>? rebuildWorkspace,

  /// Whether WorkSpaces directory users can restart their workspace. Default `true`.
  final pulumi.Input<bool?>? restartWorkspace,

  /// Whether WorkSpaces directory users can switch the running mode of their workspace. Default `false`.
  final pulumi.Input<bool?>? switchRunningMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeComputeType': ?changeComputeType,
      'increaseVolumeSize': ?increaseVolumeSize,
      'rebuildWorkspace': ?rebuildWorkspace,
      'restartWorkspace': ?restartWorkspace,
      'switchRunningMode': ?switchRunningMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeComputeType: pulumi.decodeOptionalInput(
        map['changeComputeType'],
        pulumi.decodeBool,
      ),
      increaseVolumeSize: pulumi.decodeOptionalInput(
        map['increaseVolumeSize'],
        pulumi.decodeBool,
      ),
      rebuildWorkspace: pulumi.decodeOptionalInput(
        map['rebuildWorkspace'],
        pulumi.decodeBool,
      ),
      restartWorkspace: pulumi.decodeOptionalInput(
        map['restartWorkspace'],
        pulumi.decodeBool,
      ),
      switchRunningMode: pulumi.decodeOptionalInput(
        map['switchRunningMode'],
        pulumi.decodeBool,
      ),
    );
  }
}
