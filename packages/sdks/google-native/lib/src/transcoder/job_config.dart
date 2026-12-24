// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ad_break.dart';
import 'edit_atom.dart';
import 'elementary_stream.dart';
import 'encryption.dart';
import 'input_type.dart';
import 'manifest.dart';
import 'mux_stream.dart';
import 'output_type.dart';
import 'overlay.dart';
import 'pubsub_destination.dart';
import 'sprite_sheet.dart';

/// Job configuration
class const JobConfig({
  /// List of ad breaks. Specifies where to insert ad break tags in the output manifests.
  final pulumi.Input<List<AdBreak>?>? adBreaks,

  /// List of edit atoms. Defines the ultimate timeline of the resulting file or manifest.
  final pulumi.Input<List<EditAtom>?>? editList,

  /// List of elementary streams.
  final pulumi.Input<List<ElementaryStream>?>? elementaryStreams,

  /// List of encryption configurations for the content. Each configuration has an ID. Specify this ID in the MuxStream.encryption_id field to indicate the configuration to use for that `MuxStream` output.
  final pulumi.Input<List<Encryption>?>? encryptions,

  /// List of input assets stored in Cloud Storage.
  final pulumi.Input<List<InputType>?>? inputs,

  /// List of output manifests.
  final pulumi.Input<List<Manifest>?>? manifests,

  /// List of multiplexing settings for output streams.
  final pulumi.Input<List<MuxStream>?>? muxStreams,

  /// Output configuration.
  final pulumi.Input<OutputType?>? output,

  /// List of overlays on the output video, in descending Z-order.
  final pulumi.Input<List<Overlay>?>? overlays,

  /// Destination on Pub/Sub.
  final pulumi.Input<PubsubDestination?>? pubsubDestination,

  /// List of output sprite sheets. Spritesheets require at least one VideoStream in the Jobconfig.
  final pulumi.Input<List<SpriteSheet>?>? spriteSheets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adBreaks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AdBreak>,
            List<Map<String, dynamic>>
          >(
            adBreaks,
            (value) => pulumi.Input.encodeList<AdBreak, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'editList':
          ?pulumi.Input.mapOptionalInputValue<
            List<EditAtom>,
            List<Map<String, dynamic>>
          >(
            editList,
            (value) => pulumi.Input.encodeList<EditAtom, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'elementaryStreams':
          ?pulumi.Input.mapOptionalInputValue<
            List<ElementaryStream>,
            List<Map<String, dynamic>>
          >(
            elementaryStreams,
            (value) =>
                pulumi.Input.encodeList<ElementaryStream, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'encryptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Encryption>,
            List<Map<String, dynamic>>
          >(
            encryptions,
            (value) =>
                pulumi.Input.encodeList<Encryption, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InputType>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) => pulumi.Input.encodeList<InputType, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'manifests':
          ?pulumi.Input.mapOptionalInputValue<
            List<Manifest>,
            List<Map<String, dynamic>>
          >(
            manifests,
            (value) => pulumi.Input.encodeList<Manifest, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'muxStreams':
          ?pulumi.Input.mapOptionalInputValue<
            List<MuxStream>,
            List<Map<String, dynamic>>
          >(
            muxStreams,
            (value) => pulumi.Input.encodeList<MuxStream, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'output':
          ?pulumi.Input.mapOptionalInputValue<OutputType, Map<String, dynamic>>(
            output,
            (value) => value.toMap(),
          ),
      'overlays':
          ?pulumi.Input.mapOptionalInputValue<
            List<Overlay>,
            List<Map<String, dynamic>>
          >(
            overlays,
            (value) => pulumi.Input.encodeList<Overlay, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'pubsubDestination':
          ?pulumi.Input.mapOptionalInputValue<
            PubsubDestination,
            Map<String, dynamic>
          >(pubsubDestination, (value) => value.toMap()),
      'spriteSheets':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpriteSheet>,
            List<Map<String, dynamic>>
          >(
            spriteSheets,
            (value) =>
                pulumi.Input.encodeList<SpriteSheet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adBreaks: pulumi.decodeOptionalInput(
        map['adBreaks'],
        (value) => pulumi.decodeObjectList(value, AdBreak.fromMap),
      ),
      editList: pulumi.decodeOptionalInput(
        map['editList'],
        (value) => pulumi.decodeObjectList(value, EditAtom.fromMap),
      ),
      elementaryStreams: pulumi.decodeOptionalInput(
        map['elementaryStreams'],
        (value) => pulumi.decodeObjectList(value, ElementaryStream.fromMap),
      ),
      encryptions: pulumi.decodeOptionalInput(
        map['encryptions'],
        (value) => pulumi.decodeObjectList(value, Encryption.fromMap),
      ),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeObjectList(value, InputType.fromMap),
      ),
      manifests: pulumi.decodeOptionalInput(
        map['manifests'],
        (value) => pulumi.decodeObjectList(value, Manifest.fromMap),
      ),
      muxStreams: pulumi.decodeOptionalInput(
        map['muxStreams'],
        (value) => pulumi.decodeObjectList(value, MuxStream.fromMap),
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        OutputType.fromMap,
      ),
      overlays: pulumi.decodeOptionalInput(
        map['overlays'],
        (value) => pulumi.decodeObjectList(value, Overlay.fromMap),
      ),
      pubsubDestination: pulumi.decodeOptionalObjectInput(
        map['pubsubDestination'],
        PubsubDestination.fromMap,
      ),
      spriteSheets: pulumi.decodeOptionalInput(
        map['spriteSheets'],
        (value) => pulumi.decodeObjectList(value, SpriteSheet.fromMap),
      ),
    );
  }
}
