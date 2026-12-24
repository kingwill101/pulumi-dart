// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ivs_channel_channel_args_doc}
/// The set of arguments for Channel.
/// {@endtemplate}
/// {@macro pulumi_ivs_channel_channel_args_doc}
class const ChannelArgs({
  /// If `true`, channel is private (enabled for playback authorization).
  final pulumi.Input<bool?>? authorized,

  /// Channel latency mode. Valid values: `NORMAL`, `LOW`.
  final pulumi.Input<String?>? latencyMode,

  /// Channel name.
  final pulumi.Input<String?>? name,

  /// Recording configuration ARN.
  final pulumi.Input<String?>? recordingConfigurationArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Channel type, which determines the allowable resolution and bitrate. Valid values: `STANDARD`, `BASIC`, `ADVANCED_SD`, `ADVANCED_HD`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorized': ?authorized,
      'latencyMode': ?latencyMode,
      'name': ?name,
      'recordingConfigurationArn': ?recordingConfigurationArn,
      'region': ?region,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorized: pulumi.decodeOptionalInput(
        map['authorized'],
        pulumi.decodeBool,
      ),
      latencyMode: pulumi.decodeOptionalInput(
        map['latencyMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recordingConfigurationArn: pulumi.decodeOptionalInput(
        map['recordingConfigurationArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
