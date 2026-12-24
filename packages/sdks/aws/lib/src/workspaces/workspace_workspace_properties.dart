// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceWorkspaceProperties({
  /// Compute type. For more information, see [Amazon WorkSpaces Bundles](http://aws.amazon.com/workspaces/details/#Amazon_WorkSpaces_Bundles). Valid values are `VALUE`, `STANDARD`, `PERFORMANCE`, `POWER`, `GRAPHICS`, `POWERPRO`, `GENERALPURPOSE_4XLARGE`, `GENERALPURPOSE_8XLARGE`, `GRAPHICSPRO`, `GRAPHICS_G4DN`, `GRAPHICSPRO_G4DN`, `GRAPHICS_G6_XLARGE`, `GRAPHICS_G6_2XLARGE`, `GRAPHICS_G6_4XLARGE`, `GRAPHICS_G6_8XLARGE`, `GRAPHICS_G6_16XLARGE`, `GRAPHICS_GR6_4XLARGE`, `GRAPHICS_GR6_8XLARGE`, `GRAPHICS_G6F_LARGE`, `GRAPHICS_G6F_XLARGE`, `GRAPHICS_G6F_2XLARGE`, `GRAPHICS_G6F_4XLARGE`, and `GRAPHICS_GR6F_4XLARGE`.
  final pulumi.Input<String?>? computeTypeName,

  /// Size of the root volume.
  final pulumi.Input<int?>? rootVolumeSizeGib,

  /// Running mode. For more information, see [Manage the WorkSpace Running Mode](https://docs.aws.amazon.com/workspaces/latest/adminguide/running-mode.html). Valid values are `AUTO_STOP` and `ALWAYS_ON`.
  final pulumi.Input<String?>? runningMode,

  /// Time after a user logs off when WorkSpaces are automatically stopped. Configured in 60-minute intervals.
  final pulumi.Input<int?>? runningModeAutoStopTimeoutInMinutes,

  /// Size of the user storage.
  final pulumi.Input<int?>? userVolumeSizeGib,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeTypeName': ?computeTypeName,
      'rootVolumeSizeGib': ?rootVolumeSizeGib,
      'runningMode': ?runningMode,
      'runningModeAutoStopTimeoutInMinutes':
          ?runningModeAutoStopTimeoutInMinutes,
      'userVolumeSizeGib': ?userVolumeSizeGib,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeTypeName: pulumi.decodeOptionalInput(
        map['computeTypeName'],
        pulumi.decodeString,
      ),
      rootVolumeSizeGib: pulumi.decodeOptionalInput(
        map['rootVolumeSizeGib'],
        pulumi.decodeInt,
      ),
      runningMode: pulumi.decodeOptionalInput(
        map['runningMode'],
        pulumi.decodeString,
      ),
      runningModeAutoStopTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['runningModeAutoStopTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      userVolumeSizeGib: pulumi.decodeOptionalInput(
        map['userVolumeSizeGib'],
        pulumi.decodeInt,
      ),
    );
  }
}
