// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_efs_get_mount_target_get_mount_target_args_doc}
/// Arguments for getMountTarget.
/// {@endtemplate}
/// {@macro pulumi_efs_get_mount_target_get_mount_target_args_doc}
class const GetMountTargetArgs({
  /// ID or ARN of the access point whose mount target that you want to find. It must be included if a `fileSystemId` and `mountTargetId` are not included.
  final pulumi.Input<String?>? accessPointId,

  /// ID or ARN of the file system whose mount target that you want to find. It must be included if an `accessPointId` and `mountTargetId` are not included.
  final pulumi.Input<String?>? fileSystemId,

  /// ID or ARN of the mount target that you want to find. It must be included in your request if an `accessPointId` and `fileSystemId` are not included.
  final pulumi.Input<String?>? mountTargetId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointId': ?accessPointId,
      'fileSystemId': ?fileSystemId,
      'mountTargetId': ?mountTargetId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointId: pulumi.decodeOptionalInput(
        map['accessPointId'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      mountTargetId: pulumi.decodeOptionalInput(
        map['mountTargetId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
