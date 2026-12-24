// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_target_definition.dart';
import 'stream_timeouts.dart';

/// {@template pulumi_dsql_stream_stream_args_doc}
/// The set of arguments for Stream.
/// {@endtemplate}
/// {@macro pulumi_dsql_stream_stream_args_doc}
class const StreamArgs({
  /// ID of the cluster for which to create the stream.
  required final pulumi.Input<String> clusterIdentifier,

  /// Format of the stream records. Valid values: `JSON`.
  required final pulumi.Input<String> format,

  /// Ordering mode for the stream. Determines how change events are ordered when delivered to the target. Valid values: `UNORDERED`.
  required final pulumi.Input<String> ordering,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Target destination configuration for the stream. Contains Kinesis stream configuration including stream ARN and IAM role ARN. See `targetDefinition` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<StreamTargetDefinition> targetDefinition,
  final pulumi.Input<StreamTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIdentifier': clusterIdentifier,
      'format': format,
      'ordering': ordering,
      'region': ?region,
      'tags': ?tags,
      'targetDefinition':
          pulumi.Input.mapInputValue<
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
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      ordering: pulumi.decodeInput(map['ordering'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDefinition: pulumi.decodeObjectInput(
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
