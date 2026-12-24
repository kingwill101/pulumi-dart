// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_target_definition.dart';
import 'stream_timeouts.dart';

/// Input properties used for looking up and filtering Stream resources.
class const StreamState({
  /// ARN of the retrieved stream.
  final pulumi.Input<String?>? arn,

  /// ID of the cluster for which to create the stream.
  final pulumi.Input<String?>? clusterIdentifier,

  /// Time when the stream was created.
  final pulumi.Input<String?>? creationTime,

  /// Format of the stream records. Valid values: `JSON`.
  final pulumi.Input<String?>? format,

  /// Ordering mode for the stream. Determines how change events are ordered when delivered to the target. Valid values: `UNORDERED`.
  final pulumi.Input<String?>? ordering,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current status of the retrieved stream. Valid values: `CREATING`, `ACTIVE`, `DELETING`, `DELETED`, `FAILED`, `IMPAIRED`.
  final pulumi.Input<String?>? status,

  /// ID of the retrieved stream.
  final pulumi.Input<String?>? streamIdentifier,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Target destination configuration for the stream. Contains Kinesis stream configuration including stream ARN and IAM role ARN. See `targetDefinition` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<StreamTargetDefinition?>? targetDefinition,
  final pulumi.Input<StreamTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterIdentifier': ?clusterIdentifier,
      'creationTime': ?creationTime,
      'format': ?format,
      'ordering': ?ordering,
      'region': ?region,
      'status': ?status,
      'streamIdentifier': ?streamIdentifier,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            StreamTargetDefinition,
            Map<String, dynamic>
          >(targetDefinition, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            StreamTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      ordering: pulumi.decodeOptionalInput(
        map['ordering'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      streamIdentifier: pulumi.decodeOptionalInput(
        map['streamIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDefinition: pulumi.decodeOptionalObjectInput(
        map['targetDefinition'],
        StreamTargetDefinition.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        StreamTimeouts.fromMap,
      ),
    );
  }
}
