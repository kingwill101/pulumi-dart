// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact.dart';
import 'command.dart';
import 'source.dart';

/// Provenance of a build. Contains all information needed to verify the full details about the build from source to completion.
class const BuildProvenance({
  /// Special options applied to this build. This is a catch-all field where build providers can enter any desired additional details.
  final pulumi.Input<Map<String, String>?>? buildOptions,

  /// Version string of the builder at the time this build was executed.
  final pulumi.Input<String?>? builderVersion,

  /// Output of the build.
  final pulumi.Input<List<Artifact>?>? builtArtifacts,

  /// Commands requested by the build.
  final pulumi.Input<List<Command>?>? commands,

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
  final pulumi.Input<Source?>? sourceProvenance,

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
            List<Artifact>,
            List<Map<String, dynamic>>
          >(
            builtArtifacts,
            (value) => pulumi.Input.encodeList<Artifact, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'commands':
          ?pulumi.Input.mapOptionalInputValue<
            List<Command>,
            List<Map<String, dynamic>>
          >(
            commands,
            (value) => pulumi.Input.encodeList<Command, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'createTime': ?createTime,
      'creator': ?creator,
      'endTime': ?endTime,
      'id': id,
      'logsUri': ?logsUri,
      'project': ?project,
      'sourceProvenance':
          ?pulumi.Input.mapOptionalInputValue<Source, Map<String, dynamic>>(
            sourceProvenance,
            (value) => value.toMap(),
          ),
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
        (value) => pulumi.decodeObjectList(value, Artifact.fromMap),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeObjectList(value, Command.fromMap),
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
        Source.fromMap,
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
