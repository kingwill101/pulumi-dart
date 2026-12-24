// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_cdi_input_specification.dart';
import 'channel_destination.dart';
import 'channel_encoder_settings.dart';
import 'channel_input_attachment.dart';
import 'channel_input_specification.dart';
import 'channel_maintenance.dart';
import 'channel_vpc.dart';

/// {@template pulumi_medialive_channel_channel_args_doc}
/// The set of arguments for Channel.
/// {@endtemplate}
/// {@macro pulumi_medialive_channel_channel_args_doc}
class const ChannelArgs({
  /// Specification of CDI inputs for this channel. See `cdiInputSpecification` Block for details.
  final pulumi.Input<ChannelCdiInputSpecification?>? cdiInputSpecification,

  /// Class of the channel. Valid values: `STANDARD`, `SINGLE_PIPELINE`.
  required final pulumi.Input<String> channelClass,

  /// Destinations for the channel. See `destinations` Block for details.
  required final pulumi.Input<List<ChannelDestination>> destinations,

  /// Encoder settings. See `encoderSettings` Block for details.
  required final pulumi.Input<ChannelEncoderSettings> encoderSettings,

  /// Input attachments for the channel. See `inputAttachments` Block for details.
  required final pulumi.Input<List<ChannelInputAttachment>> inputAttachments,

  /// Specification of network and file inputs for the channel. See `inputSpecification` Block for details.
  required final pulumi.Input<ChannelInputSpecification> inputSpecification,

  /// Level of verbosity for the logs written to CloudWatch Logs.
  final pulumi.Input<String?>? logLevel,

  /// Maintenance settings for this channel. See `maintenance` Block for details.
  final pulumi.Input<ChannelMaintenance?>? maintenance,

  /// Name of the channel.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role for the channel.
  final pulumi.Input<String?>? roleArn,

  /// Whether to start/stop channel. Default: `false`.
  final pulumi.Input<bool?>? startChannel,

  /// Map of tags to assign to the channel. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Settings for the VPC outputs. See `vpc` Block for details.
  final pulumi.Input<ChannelVpc?>? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdiInputSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelCdiInputSpecification,
            Map<String, dynamic>
          >(cdiInputSpecification, (value) => value.toMap()),
      'channelClass': channelClass,
      'destinations':
          pulumi.Input.mapInputValue<
            List<ChannelDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encoderSettings':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettings,
            Map<String, dynamic>
          >(encoderSettings, (value) => value.toMap()),
      'inputAttachments':
          pulumi.Input.mapInputValue<
            List<ChannelInputAttachment>,
            List<Map<String, dynamic>>
          >(
            inputAttachments,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelInputAttachment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputSpecification':
          pulumi.Input.mapInputValue<
            ChannelInputSpecification,
            Map<String, dynamic>
          >(inputSpecification, (value) => value.toMap()),
      'logLevel': ?logLevel,
      'maintenance':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelMaintenance,
            Map<String, dynamic>
          >(maintenance, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'startChannel': ?startChannel,
      'tags': ?tags,
      'vpc':
          ?pulumi.Input.mapOptionalInputValue<ChannelVpc, Map<String, dynamic>>(
            vpc,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdiInputSpecification: pulumi.decodeOptionalObjectInput(
        map['cdiInputSpecification'],
        ChannelCdiInputSpecification.fromMap,
      ),
      channelClass: pulumi.decodeInput(
        map['channelClass'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(value, ChannelDestination.fromMap),
      ),
      encoderSettings: pulumi.decodeObjectInput(
        map['encoderSettings'],
        ChannelEncoderSettings.fromMap,
      ),
      inputAttachments: pulumi.decodeInput(
        map['inputAttachments'],
        (value) =>
            pulumi.decodeObjectList(value, ChannelInputAttachment.fromMap),
      ),
      inputSpecification: pulumi.decodeObjectInput(
        map['inputSpecification'],
        ChannelInputSpecification.fromMap,
      ),
      logLevel: pulumi.decodeOptionalInput(
        map['logLevel'],
        pulumi.decodeString,
      ),
      maintenance: pulumi.decodeOptionalObjectInput(
        map['maintenance'],
        ChannelMaintenance.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      startChannel: pulumi.decodeOptionalInput(
        map['startChannel'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpc: pulumi.decodeOptionalObjectInput(map['vpc'], ChannelVpc.fromMap),
    );
  }
}
