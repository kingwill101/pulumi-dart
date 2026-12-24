// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recording_configuration_destination_configuration.dart';
import 'recording_configuration_thumbnail_configuration.dart';

/// {@template pulumi_ivs_recording_configuration_recording_configuration_args_doc}
/// The set of arguments for RecordingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_ivs_recording_configuration_recording_configuration_args_doc}
class const RecordingConfigurationArgs({
  /// Object containing destination configuration for where recorded video will be stored.
  required final pulumi.Input<RecordingConfigurationDestinationConfiguration>
  destinationConfiguration,

  /// Recording Configuration name.
  final pulumi.Input<String?>? name,

  /// If a broadcast disconnects and then reconnects within the specified interval, the multiple streams will be considered a single broadcast and merged together.
  final pulumi.Input<int?>? recordingReconnectWindowSeconds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Object containing information to enable/disable the recording of thumbnails for a live session and modify the interval at which thumbnails are generated for the live session.
  final pulumi.Input<RecordingConfigurationThumbnailConfiguration?>?
  thumbnailConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationConfiguration':
          pulumi.Input.mapInputValue<
            RecordingConfigurationDestinationConfiguration,
            Map<String, dynamic>
          >(destinationConfiguration, (value) => value.toMap()),
      'name': ?name,
      'recordingReconnectWindowSeconds': ?recordingReconnectWindowSeconds,
      'region': ?region,
      'tags': ?tags,
      'thumbnailConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RecordingConfigurationThumbnailConfiguration,
            Map<String, dynamic>
          >(thumbnailConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationConfiguration: pulumi.decodeObjectInput(
        map['destinationConfiguration'],
        RecordingConfigurationDestinationConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recordingReconnectWindowSeconds: pulumi.decodeOptionalInput(
        map['recordingReconnectWindowSeconds'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbnailConfiguration: pulumi.decodeOptionalObjectInput(
        map['thumbnailConfiguration'],
        RecordingConfigurationThumbnailConfiguration.fromMap,
      ),
    );
  }
}
