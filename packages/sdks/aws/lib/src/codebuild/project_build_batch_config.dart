// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_build_batch_config_restrictions.dart';

class const ProjectBuildBatchConfig({
  /// Specifies if the build artifacts for the batch build should be combined into a single
  /// artifact location.
  final pulumi.Input<bool?>? combineArtifacts,

  /// Configuration block specifying the restrictions for the batch build. Detailed below.
  final pulumi.Input<ProjectBuildBatchConfigRestrictions?>? restrictions,

  /// Specifies the service role ARN for the batch build project.
  required final pulumi.Input<String> serviceRole,

  /// Specifies the maximum amount of time, in minutes, that the batch build must be
  /// completed in.
  final pulumi.Input<int?>? timeoutInMins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'combineArtifacts': ?combineArtifacts,
      'restrictions':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectBuildBatchConfigRestrictions,
            Map<String, dynamic>
          >(restrictions, (value) => value.toMap()),
      'serviceRole': serviceRole,
      'timeoutInMins': ?timeoutInMins,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      combineArtifacts: pulumi.decodeOptionalInput(
        map['combineArtifacts'],
        pulumi.decodeBool,
      ),
      restrictions: pulumi.decodeOptionalObjectInput(
        map['restrictions'],
        ProjectBuildBatchConfigRestrictions.fromMap,
      ),
      serviceRole: pulumi.decodeInput(map['serviceRole'], pulumi.decodeString),
      timeoutInMins: pulumi.decodeOptionalInput(
        map['timeoutInMins'],
        pulumi.decodeInt,
      ),
    );
  }
}
