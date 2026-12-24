// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ad_break_response.dart';
import 'edit_atom_response.dart';
import 'elementary_stream_response.dart';
import 'encryption_response.dart';
import 'input_response.dart';
import 'manifest_response.dart';
import 'mux_stream_response.dart';
import 'output_response.dart';
import 'overlay_response.dart';
import 'pubsub_destination_response.dart';
import 'sprite_sheet_response.dart';

/// Job configuration
class const JobConfigResponse({
  /// List of ad breaks. Specifies where to insert ad break tags in the output manifests.
  required final pulumi.Input<List<AdBreakResponse>> adBreaks,

  /// List of edit atoms. Defines the ultimate timeline of the resulting file or manifest.
  required final pulumi.Input<List<EditAtomResponse>> editList,

  /// List of elementary streams.
  required final pulumi.Input<List<ElementaryStreamResponse>> elementaryStreams,

  /// List of encryption configurations for the content. Each configuration has an ID. Specify this ID in the MuxStream.encryption_id field to indicate the configuration to use for that `MuxStream` output.
  required final pulumi.Input<List<EncryptionResponse>> encryptions,

  /// List of input assets stored in Cloud Storage.
  required final pulumi.Input<List<InputResponse>> inputs,

  /// List of output manifests.
  required final pulumi.Input<List<ManifestResponse>> manifests,

  /// List of multiplexing settings for output streams.
  required final pulumi.Input<List<MuxStreamResponse>> muxStreams,

  /// Output configuration.
  required final pulumi.Input<OutputResponse> output,

  /// List of overlays on the output video, in descending Z-order.
  required final pulumi.Input<List<OverlayResponse>> overlays,

  /// Destination on Pub/Sub.
  required final pulumi.Input<PubsubDestinationResponse> pubsubDestination,

  /// List of output sprite sheets. Spritesheets require at least one VideoStream in the Jobconfig.
  required final pulumi.Input<List<SpriteSheetResponse>> spriteSheets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adBreaks':
          pulumi.Input.mapInputValue<
            List<AdBreakResponse>,
            List<Map<String, dynamic>>
          >(
            adBreaks,
            (value) =>
                pulumi.Input.encodeList<AdBreakResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'editList':
          pulumi.Input.mapInputValue<
            List<EditAtomResponse>,
            List<Map<String, dynamic>>
          >(
            editList,
            (value) =>
                pulumi.Input.encodeList<EditAtomResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'elementaryStreams':
          pulumi.Input.mapInputValue<
            List<ElementaryStreamResponse>,
            List<Map<String, dynamic>>
          >(
            elementaryStreams,
            (value) =>
                pulumi.Input.encodeList<
                  ElementaryStreamResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptions':
          pulumi.Input.mapInputValue<
            List<EncryptionResponse>,
            List<Map<String, dynamic>>
          >(
            encryptions,
            (value) =>
                pulumi.Input.encodeList<
                  EncryptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputs':
          pulumi.Input.mapInputValue<
            List<InputResponse>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<InputResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'manifests':
          pulumi.Input.mapInputValue<
            List<ManifestResponse>,
            List<Map<String, dynamic>>
          >(
            manifests,
            (value) =>
                pulumi.Input.encodeList<ManifestResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'muxStreams':
          pulumi.Input.mapInputValue<
            List<MuxStreamResponse>,
            List<Map<String, dynamic>>
          >(
            muxStreams,
            (value) =>
                pulumi.Input.encodeList<
                  MuxStreamResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'output':
          pulumi.Input.mapInputValue<OutputResponse, Map<String, dynamic>>(
            output,
            (value) => value.toMap(),
          ),
      'overlays':
          pulumi.Input.mapInputValue<
            List<OverlayResponse>,
            List<Map<String, dynamic>>
          >(
            overlays,
            (value) =>
                pulumi.Input.encodeList<OverlayResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'pubsubDestination':
          pulumi.Input.mapInputValue<
            PubsubDestinationResponse,
            Map<String, dynamic>
          >(pubsubDestination, (value) => value.toMap()),
      'spriteSheets':
          pulumi.Input.mapInputValue<
            List<SpriteSheetResponse>,
            List<Map<String, dynamic>>
          >(
            spriteSheets,
            (value) =>
                pulumi.Input.encodeList<
                  SpriteSheetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adBreaks: pulumi.decodeInput(
        map['adBreaks'],
        (value) => pulumi.decodeObjectList(value, AdBreakResponse.fromMap),
      ),
      editList: pulumi.decodeInput(
        map['editList'],
        (value) => pulumi.decodeObjectList(value, EditAtomResponse.fromMap),
      ),
      elementaryStreams: pulumi.decodeInput(
        map['elementaryStreams'],
        (value) =>
            pulumi.decodeObjectList(value, ElementaryStreamResponse.fromMap),
      ),
      encryptions: pulumi.decodeInput(
        map['encryptions'],
        (value) => pulumi.decodeObjectList(value, EncryptionResponse.fromMap),
      ),
      inputs: pulumi.decodeInput(
        map['inputs'],
        (value) => pulumi.decodeObjectList(value, InputResponse.fromMap),
      ),
      manifests: pulumi.decodeInput(
        map['manifests'],
        (value) => pulumi.decodeObjectList(value, ManifestResponse.fromMap),
      ),
      muxStreams: pulumi.decodeInput(
        map['muxStreams'],
        (value) => pulumi.decodeObjectList(value, MuxStreamResponse.fromMap),
      ),
      output: pulumi.decodeObjectInput(map['output'], OutputResponse.fromMap),
      overlays: pulumi.decodeInput(
        map['overlays'],
        (value) => pulumi.decodeObjectList(value, OverlayResponse.fromMap),
      ),
      pubsubDestination: pulumi.decodeObjectInput(
        map['pubsubDestination'],
        PubsubDestinationResponse.fromMap,
      ),
      spriteSheets: pulumi.decodeInput(
        map['spriteSheets'],
        (value) => pulumi.decodeObjectList(value, SpriteSheetResponse.fromMap),
      ),
    );
  }
}
