// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_group_settings_ms_smooth_group_settings_destination.dart';

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsMsSmoothGroupSettings({
  /// Identifier used to associate the segments between the output and the ingest server.
  final pulumi.Input<String?>? acquisitionPointId,

  /// Whether to put a timecode in the single video track of an audio-only output.
  final pulumi.Input<String?>? audioOnlyTimecodeControl,

  /// When set to `selfSigned`, accepts self-signed certificates from the destination server.
  final pulumi.Input<String?>? certificateMode,

  /// Number of seconds to wait before retrying a connection to the server if the connection is lost.
  final pulumi.Input<int?>? connectionRetryInterval,

  /// Smooth Streaming publish point on an IIS server. See `destination` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsMsSmoothGroupSettingsDestination
  >
  destination,

  /// Microsoft Smooth channel ID that is sent to the IIS server.
  final pulumi.Input<String?>? eventId,

  /// How the event ID is generated.
  final pulumi.Input<String?>? eventIdMode,

  /// When set to `sendEos`, sends an end-of-stream to the IIS server when a stream stops.
  final pulumi.Input<String?>? eventStopBehavior,

  /// Size, in seconds, of the file cache for streaming outputs.
  final pulumi.Input<int?>? filecacheDuration,

  /// Length, in seconds, of mp4 fragments to generate.
  final pulumi.Input<int?>? fragmentLength,

  /// Parameter that controls output group behavior on an input loss.
  final pulumi.Input<String?>? inputLossAction,

  /// Number of retry attempts.
  final pulumi.Input<int?>? numRetries,

  /// Number of seconds to wait until a restart is initiated.
  final pulumi.Input<int?>? restartDelay,

  /// When set to `useInputSegmentation`, segmentation markers from the input are used.
  final pulumi.Input<String?>? segmentationMode,

  /// Number of milliseconds to delay the output from the second pipeline.
  final pulumi.Input<int?>? sendDelayMs,

  /// Type of the sparse track that carries timed metadata.
  final pulumi.Input<String?>? sparseTrackType,

  /// When set to `send`, sends a stream manifest so the publishing point does not start until the first segment is sent.
  final pulumi.Input<String?>? streamManifestBehavior,

  /// Timestamp offset for the event.
  final pulumi.Input<String?>? timestampOffset,

  /// Type of timestamp date offset to use.
  final pulumi.Input<String?>? timestampOffsetMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acquisitionPointId': ?acquisitionPointId,
      'audioOnlyTimecodeControl': ?audioOnlyTimecodeControl,
      'certificateMode': ?certificateMode,
      'connectionRetryInterval': ?connectionRetryInterval,
      'destination':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsMsSmoothGroupSettingsDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'eventId': ?eventId,
      'eventIdMode': ?eventIdMode,
      'eventStopBehavior': ?eventStopBehavior,
      'filecacheDuration': ?filecacheDuration,
      'fragmentLength': ?fragmentLength,
      'inputLossAction': ?inputLossAction,
      'numRetries': ?numRetries,
      'restartDelay': ?restartDelay,
      'segmentationMode': ?segmentationMode,
      'sendDelayMs': ?sendDelayMs,
      'sparseTrackType': ?sparseTrackType,
      'streamManifestBehavior': ?streamManifestBehavior,
      'timestampOffset': ?timestampOffset,
      'timestampOffsetMode': ?timestampOffsetMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acquisitionPointId: pulumi.decodeOptionalInput(
        map['acquisitionPointId'],
        pulumi.decodeString,
      ),
      audioOnlyTimecodeControl: pulumi.decodeOptionalInput(
        map['audioOnlyTimecodeControl'],
        pulumi.decodeString,
      ),
      certificateMode: pulumi.decodeOptionalInput(
        map['certificateMode'],
        pulumi.decodeString,
      ),
      connectionRetryInterval: pulumi.decodeOptionalInput(
        map['connectionRetryInterval'],
        pulumi.decodeInt,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsMsSmoothGroupSettingsDestination
            .fromMap,
      ),
      eventId: pulumi.decodeOptionalInput(map['eventId'], pulumi.decodeString),
      eventIdMode: pulumi.decodeOptionalInput(
        map['eventIdMode'],
        pulumi.decodeString,
      ),
      eventStopBehavior: pulumi.decodeOptionalInput(
        map['eventStopBehavior'],
        pulumi.decodeString,
      ),
      filecacheDuration: pulumi.decodeOptionalInput(
        map['filecacheDuration'],
        pulumi.decodeInt,
      ),
      fragmentLength: pulumi.decodeOptionalInput(
        map['fragmentLength'],
        pulumi.decodeInt,
      ),
      inputLossAction: pulumi.decodeOptionalInput(
        map['inputLossAction'],
        pulumi.decodeString,
      ),
      numRetries: pulumi.decodeOptionalInput(
        map['numRetries'],
        pulumi.decodeInt,
      ),
      restartDelay: pulumi.decodeOptionalInput(
        map['restartDelay'],
        pulumi.decodeInt,
      ),
      segmentationMode: pulumi.decodeOptionalInput(
        map['segmentationMode'],
        pulumi.decodeString,
      ),
      sendDelayMs: pulumi.decodeOptionalInput(
        map['sendDelayMs'],
        pulumi.decodeInt,
      ),
      sparseTrackType: pulumi.decodeOptionalInput(
        map['sparseTrackType'],
        pulumi.decodeString,
      ),
      streamManifestBehavior: pulumi.decodeOptionalInput(
        map['streamManifestBehavior'],
        pulumi.decodeString,
      ),
      timestampOffset: pulumi.decodeOptionalInput(
        map['timestampOffset'],
        pulumi.decodeString,
      ),
      timestampOffsetMode: pulumi.decodeOptionalInput(
        map['timestampOffsetMode'],
        pulumi.decodeString,
      ),
    );
  }
}
