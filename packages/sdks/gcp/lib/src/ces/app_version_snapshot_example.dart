// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_example_message.dart';

class const AppVersionSnapshotExample({
  /// (Output)
  /// Timestamp when the toolset was created.
  final pulumi.Input<String?>? createTime,

  /// The description of the app version.
  final pulumi.Input<String?>? description,

  /// The display name of the app version.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// The agent that initially handles the conversation. If not specified, the
  /// example represents a conversation that is handled by the root agent.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/agents/{agent}`
  final pulumi.Input<String?>? entryAgent,

  /// (Output)
  /// ETag used to ensure the object hasn't changed during a read-modify-write
  /// operation. If the etag is empty, the update will overwrite any concurrent
  /// changes.
  final pulumi.Input<String?>? etag,

  /// (Output)
  /// The example may become invalid if referencing resources are deleted.
  /// Invalid examples will not be used as few-shot examples.
  final pulumi.Input<bool?>? invalid,

  /// (Output)
  /// The collection of messages that make up the conversation.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotExampleMessage>?>? messages,

  /// (Output)
  /// Identifier. The unique identifier of the toolset.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/toolsets/{toolset}`
  final pulumi.Input<String?>? name,

  /// (Output)
  /// Timestamp when the toolset was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'entryAgent': ?entryAgent,
      'etag': ?etag,
      'invalid': ?invalid,
      'messages':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotExampleMessage>,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotExampleMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      entryAgent: pulumi.decodeOptionalInput(
        map['entryAgent'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      invalid: pulumi.decodeOptionalInput(map['invalid'], pulumi.decodeBool),
      messages: pulumi.decodeOptionalInput(
        map['messages'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotExampleMessage.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
