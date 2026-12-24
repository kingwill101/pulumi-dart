// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'message_storage_policy.dart';
import 'schema_settings.dart';

/// {@template pulumi_pubsub_v1_topic_args_doc}
/// The set of arguments for Topic.
/// {@endtemplate}
/// {@macro pulumi_pubsub_v1_topic_args_doc}
class const TopicArgs({
  /// Optional. The resource name of the Cloud KMS CryptoKey to be used to protect access to messages published on this topic. The expected format is `projects/*/locations/*/keyRings/*/cryptoKeys/*`.
  final pulumi.Input<String?>? kmsKeyName,

  /// Optional. See [Creating and managing labels] (https://cloud.google.com/pubsub/docs/labels).
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. Indicates the minimum duration to retain a message after it is published to the topic. If this field is set, messages published to the topic in the last `message_retention_duration` are always available to subscribers. For instance, it allows any attached subscription to [seek to a timestamp](https://cloud.google.com/pubsub/docs/replay-overview#seek_to_a_time) that is up to `message_retention_duration` in the past. If this field is not set, message retention is controlled by settings on individual subscriptions. Cannot be more than 31 days or less than 10 minutes.
  final pulumi.Input<String?>? messageRetentionDuration,

  /// Optional. Policy constraining the set of Google Cloud Platform regions where messages published to the topic may be stored. If not present, then no constraints are in effect.
  final pulumi.Input<MessageStoragePolicy?>? messageStoragePolicy,

  /// The name of the topic. It must have the format `"projects/{project}/topics/{topic}"`. `{topic}` must start with a letter, and contain only letters (`[A-Za-z]`), numbers (`[0-9]`), dashes (`-`), underscores (`_`), periods (`.`), tildes (`~`), plus (`+`) or percent signs (`%`). It must be between 3 and 255 characters in length, and it must not start with `"goog"`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. Reserved for future use. This field is set only in responses from the server; it is ignored if it is set in any requests.
  final pulumi.Input<bool?>? satisfiesPzs,

  /// Optional. Settings for validating messages published against a schema.
  final pulumi.Input<SchemaSettings?>? schemaSettings,
  required final pulumi.Input<String> topicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'messageRetentionDuration': ?messageRetentionDuration,
      'messageStoragePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            MessageStoragePolicy,
            Map<String, dynamic>
          >(messageStoragePolicy, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'satisfiesPzs': ?satisfiesPzs,
      'schemaSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaSettings,
            Map<String, dynamic>
          >(schemaSettings, (value) => value.toMap()),
      'topicId': topicId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      messageRetentionDuration: pulumi.decodeOptionalInput(
        map['messageRetentionDuration'],
        pulumi.decodeString,
      ),
      messageStoragePolicy: pulumi.decodeOptionalObjectInput(
        map['messageStoragePolicy'],
        MessageStoragePolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      satisfiesPzs: pulumi.decodeOptionalInput(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      schemaSettings: pulumi.decodeOptionalObjectInput(
        map['schemaSettings'],
        SchemaSettings.fromMap,
      ),
      topicId: pulumi.decodeInput(map['topicId'], pulumi.decodeString),
    );
  }
}
