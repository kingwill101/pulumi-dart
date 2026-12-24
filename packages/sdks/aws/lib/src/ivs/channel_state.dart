// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Channel resources.
class const ChannelState({
  /// ARN of the Channel.
  final pulumi.Input<String?>? arn,

  /// If `true`, channel is private (enabled for playback authorization).
  final pulumi.Input<bool?>? authorized,

  /// Channel ingest endpoint, part of the definition of an ingest server, used when setting up streaming software.
  final pulumi.Input<String?>? ingestEndpoint,

  /// Channel latency mode. Valid values: `NORMAL`, `LOW`.
  final pulumi.Input<String?>? latencyMode,

  /// Channel name.
  final pulumi.Input<String?>? name,

  /// Channel playback URL.
  final pulumi.Input<String?>? playbackUrl,

  /// Recording configuration ARN.
  final pulumi.Input<String?>? recordingConfigurationArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Channel type, which determines the allowable resolution and bitrate. Valid values: `STANDARD`, `BASIC`, `ADVANCED_SD`, `ADVANCED_HD`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authorized': ?authorized,
      'ingestEndpoint': ?ingestEndpoint,
      'latencyMode': ?latencyMode,
      'name': ?name,
      'playbackUrl': ?playbackUrl,
      'recordingConfigurationArn': ?recordingConfigurationArn,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authorized: pulumi.decodeOptionalInput(
        map['authorized'],
        pulumi.decodeBool,
      ),
      ingestEndpoint: pulumi.decodeOptionalInput(
        map['ingestEndpoint'],
        pulumi.decodeString,
      ),
      latencyMode: pulumi.decodeOptionalInput(
        map['latencyMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      playbackUrl: pulumi.decodeOptionalInput(
        map['playbackUrl'],
        pulumi.decodeString,
      ),
      recordingConfigurationArn: pulumi.decodeOptionalInput(
        map['recordingConfigurationArn'],
        pulumi.decodeString,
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
