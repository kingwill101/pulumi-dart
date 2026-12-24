// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recording_configuration_destination_configuration.dart';
import 'recording_configuration_thumbnail_configuration.dart';

/// Input properties used for looking up and filtering RecordingConfiguration resources.
class const RecordingConfigurationState({
  /// ARN of the Recording Configuration.
  final pulumi.Input<String?>? arn,

  /// Object containing destination configuration for where recorded video will be stored.
  final pulumi.Input<RecordingConfigurationDestinationConfiguration?>?
  destinationConfiguration,

  /// Recording Configuration name.
  final pulumi.Input<String?>? name,

  /// If a broadcast disconnects and then reconnects within the specified interval, the multiple streams will be considered a single broadcast and merged together.
  final pulumi.Input<int?>? recordingReconnectWindowSeconds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The current state of the Recording Configuration.
  final pulumi.Input<String?>? state,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Object containing information to enable/disable the recording of thumbnails for a live session and modify the interval at which thumbnails are generated for the live session.
  final pulumi.Input<RecordingConfigurationThumbnailConfiguration?>?
  thumbnailConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'destinationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RecordingConfigurationDestinationConfiguration,
            Map<String, dynamic>
          >(destinationConfiguration, (value) => value.toMap()),
      'name': ?name,
      'recordingReconnectWindowSeconds': ?recordingReconnectWindowSeconds,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'thumbnailConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RecordingConfigurationThumbnailConfiguration,
            Map<String, dynamic>
          >(thumbnailConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      destinationConfiguration: pulumi.decodeOptionalObjectInput(
        map['destinationConfiguration'],
        RecordingConfigurationDestinationConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recordingReconnectWindowSeconds: pulumi.decodeOptionalInput(
        map['recordingReconnectWindowSeconds'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbnailConfiguration: pulumi.decodeOptionalObjectInput(
        map['thumbnailConfiguration'],
        RecordingConfigurationThumbnailConfiguration.fromMap,
      ),
    );
  }
}
