// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_containeranalysis_v1beta1.dart';
import 'command_containeranalysis_v1beta1.dart';
import 'source_containeranalysis_v1beta1.dart';

/// Provenance of a build. Contains all information needed to verify the full details about the build from source to completion.
class const BuildProvenanceContaineranalysisV1beta1({
  /// Special options applied to this build. This is a catch-all field where build providers can enter any desired additional details.
  final pulumi.Input<Map<String, String>?>? buildOptions,

  /// Version string of the builder at the time this build was executed.
  final pulumi.Input<String?>? builderVersion,

  /// Output of the build.
  final pulumi.Input<List<ArtifactContaineranalysisV1beta1>?>? builtArtifacts,

  /// Commands requested by the build.
  final pulumi.Input<List<CommandContaineranalysisV1beta1>?>? commands,

  /// Time at which the build was created.
  final pulumi.Input<String?>? createTime,

  /// E-mail address of the user who initiated this build. Note that this was the user's e-mail address at the time the build was initiated; this address may not represent the same end-user for all time.
  final pulumi.Input<String?>? creator,

  /// Time at which execution of the build was finished.
  final pulumi.Input<String?>? endTime,

  /// Unique identifier of the build.
  required final pulumi.Input<String> id,

  /// URI where any logs for this provenance were written.
  final pulumi.Input<String?>? logsUri,

  /// ID of the project.
  final pulumi.Input<String?>? project,

  /// Details of the Source input to the build.
  final pulumi.Input<SourceContaineranalysisV1beta1?>? sourceProvenance,

  /// Time at which execution of the build was started.
  final pulumi.Input<String?>? startTime,

  /// Trigger identifier if the build was triggered automatically; empty if not.
  final pulumi.Input<String?>? triggerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildOptions': ?buildOptions,
      'builderVersion': ?builderVersion,
      'builtArtifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArtifactContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            builtArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  ArtifactContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'commands':
          ?pulumi.Input.mapOptionalInputValue<
            List<CommandContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            commands,
            (value) =>
                pulumi.Input.encodeList<
                  CommandContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'creator': ?creator,
      'endTime': ?endTime,
      'id': id,
      'logsUri': ?logsUri,
      'project': ?project,
      'sourceProvenance':
          ?pulumi.Input.mapOptionalInputValue<
            SourceContaineranalysisV1beta1,
            Map<String, dynamic>
          >(sourceProvenance, (value) => value.toMap()),
      'startTime': ?startTime,
      'triggerId': ?triggerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildOptions: pulumi.decodeOptionalInput(
        map['buildOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      builderVersion: pulumi.decodeOptionalInput(
        map['builderVersion'],
        pulumi.decodeString,
      ),
      builtArtifacts: pulumi.decodeOptionalInput(
        map['builtArtifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          ArtifactContaineranalysisV1beta1.fromMap,
        ),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeObjectList(
          value,
          CommandContaineranalysisV1beta1.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      creator: pulumi.decodeOptionalInput(map['creator'], pulumi.decodeString),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      logsUri: pulumi.decodeOptionalInput(map['logsUri'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sourceProvenance: pulumi.decodeOptionalObjectInput(
        map['sourceProvenance'],
        SourceContaineranalysisV1beta1.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      triggerId: pulumi.decodeOptionalInput(
        map['triggerId'],
        pulumi.decodeString,
      ),
    );
  }
}
