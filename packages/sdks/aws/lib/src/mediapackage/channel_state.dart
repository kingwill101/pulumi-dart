// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_hls_ingest.dart';

/// Input properties used for looking up and filtering Channel resources.
class ChannelState {
  /// ARN of the channel
  final pulumi.Input<String?>? arn;

  /// Unique identifier describing the channel
  final pulumi.Input<String?>? channelId;

  /// Description of the channel
  final pulumi.Input<String?>? description;

  /// Single item list of HLS ingest information
  final pulumi.Input<List<ChannelHlsIngest>?>? hlsIngests;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;

  /// Creates a new [ChannelState].
  /// [arn] ARN of the channel
  /// [channelId] Unique identifier describing the channel
  /// [description] Description of the channel
  /// [hlsIngests] Single item list of HLS ingest information
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [tags] Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  new({
    this.arn,
    this.channelId,
    pulumi.Input<String?>? description,
    this.hlsIngests,
    this.region,
    this.tags,
    this.tagsAll,
  }) : description = description ?? pulumi.Input.fromValue('Managed by Pulumi');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'channelId': ?channelId,
      'description': ?description,
      'hlsIngests':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelHlsIngest>,
            List<Map<String, dynamic>>
          >(
            hlsIngests,
            (value) =>
                pulumi.Input.encodeList<ChannelHlsIngest, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      channelId: pulumi.decodeOptionalInput(
        map['channelId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hlsIngests: pulumi.decodeOptionalInput(
        map['hlsIngests'],
        (value) => pulumi.decodeObjectList(value, ChannelHlsIngest.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
