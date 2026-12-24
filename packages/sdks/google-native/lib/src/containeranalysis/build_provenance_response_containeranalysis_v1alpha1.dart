// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_response_containeranalysis_v1alpha1.dart';
import 'command_response_containeranalysis_v1alpha1.dart';
import 'source_response_containeranalysis_v1alpha1.dart';

/// Provenance of a build. Contains all information needed to verify the full details about the build from source to completion.
class const BuildProvenanceResponseContaineranalysisV1alpha1({
  /// Special options applied to this build. This is a catch-all field where build providers can enter any desired additional details.
  required final pulumi.Input<Map<String, String>> buildOptions,

  /// Version string of the builder at the time this build was executed.
  required final pulumi.Input<String> builderVersion,

  /// Output of the build.
  required final pulumi.Input<List<ArtifactResponseContaineranalysisV1alpha1>>
  builtArtifacts,

  /// Commands requested by the build.
  required final pulumi.Input<List<CommandResponseContaineranalysisV1alpha1>>
  commands,

  /// Time at which the build was created.
  required final pulumi.Input<String> createTime,

  /// E-mail address of the user who initiated this build. Note that this was the user's e-mail address at the time the build was initiated; this address may not represent the same end-user for all time.
  required final pulumi.Input<String> creator,

  /// Time at which execution of the build was finished.
  required final pulumi.Input<String> finishTime,

  /// Google Cloud Storage bucket where logs were written.
  required final pulumi.Input<String> logsBucket,

  /// ID of the project.
  required final pulumi.Input<String> project,

  /// Details of the Source input to the build.
  required final pulumi.Input<SourceResponseContaineranalysisV1alpha1>
  sourceProvenance,

  /// Time at which execution of the build was started.
  required final pulumi.Input<String> startTime,

  /// Trigger identifier if the build was triggered automatically; empty if not.
  required final pulumi.Input<String> triggerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildOptions': buildOptions,
      'builderVersion': builderVersion,
      'builtArtifacts':
          pulumi.Input.mapInputValue<
            List<ArtifactResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            builtArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  ArtifactResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'commands':
          pulumi.Input.mapInputValue<
            List<CommandResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            commands,
            (value) =>
                pulumi.Input.encodeList<
                  CommandResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': createTime,
      'creator': creator,
      'finishTime': finishTime,
      'logsBucket': logsBucket,
      'project': project,
      'sourceProvenance':
          pulumi.Input.mapInputValue<
            SourceResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(sourceProvenance, (value) => value.toMap()),
      'startTime': startTime,
      'triggerId': triggerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildOptions: pulumi.decodeInput(
        map['buildOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      builderVersion: pulumi.decodeInput(
        map['builderVersion'],
        pulumi.decodeString,
      ),
      builtArtifacts: pulumi.decodeInput(
        map['builtArtifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          ArtifactResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      commands: pulumi.decodeInput(
        map['commands'],
        (value) => pulumi.decodeObjectList(
          value,
          CommandResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeInput(map['creator'], pulumi.decodeString),
      finishTime: pulumi.decodeInput(map['finishTime'], pulumi.decodeString),
      logsBucket: pulumi.decodeInput(map['logsBucket'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      sourceProvenance: pulumi.decodeObjectInput(
        map['sourceProvenance'],
        SourceResponseContaineranalysisV1alpha1.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      triggerId: pulumi.decodeInput(map['triggerId'], pulumi.decodeString),
    );
  }
}
