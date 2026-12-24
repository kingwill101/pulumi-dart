// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compression_type.dart';

class ExportDocker {
  /// Attach an arbitrary key/value annotation to the image.
  final pulumi.Input<Map<String, String>?>? annotations;

  /// The compression type to use.
  final pulumi.Input<CompressionType?>? compression;

  /// Compression level from 0 to 22.
  final pulumi.Input<int?>? compressionLevel;

  /// The local export path.
  final pulumi.Input<String?>? dest;

  /// Forcefully apply compression.
  final pulumi.Input<bool?>? forceCompression;

  /// Specify images names to export. This is overridden if tags are already specified.
  final pulumi.Input<List<String>?>? names;

  /// Use OCI media types in exporter manifests.
  final pulumi.Input<bool?>? ociMediaTypes;

  /// Bundle the output into a tarball layout.
  final pulumi.Input<bool?>? tar;

  /// Creates a new [ExportDocker].
  /// [annotations] Attach an arbitrary key/value annotation to the image.
  /// [compression] The compression type to use.
  /// [compressionLevel] Compression level from 0 to 22.
  /// [dest] The local export path.
  /// [forceCompression] Forcefully apply compression.
  /// [names] Specify images names to export. This is overridden if tags are already specified.
  /// [ociMediaTypes] Use OCI media types in exporter manifests.
  /// [tar] Bundle the output into a tarball layout.
  new({
    this.annotations,
    pulumi.Input<CompressionType?>? compression,
    pulumi.Input<int?>? compressionLevel,
    this.dest,
    pulumi.Input<bool?>? forceCompression,
    this.names,
    pulumi.Input<bool?>? ociMediaTypes,
    pulumi.Input<bool?>? tar,
  }) : compression =
           compression ??
           pulumi.Input.fromValue(CompressionType.fromValue('gzip')),
       compressionLevel = compressionLevel ?? pulumi.Input.fromValue(0),
       forceCompression = forceCompression ?? pulumi.Input.fromValue(false),
       ociMediaTypes = ociMediaTypes ?? pulumi.Input.fromValue(false),
       tar = tar ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'compression':
          ?pulumi.Input.mapOptionalInputValue<CompressionType, String>(
            compression,
            (value) => value.wireValue,
          ),
      'compressionLevel': ?compressionLevel,
      'dest': ?dest,
      'forceCompression': ?forceCompression,
      'names': ?names,
      'ociMediaTypes': ?ociMediaTypes,
      'tar': ?tar,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      compression: pulumi.decodeEnumOptionalInput(
        map['compression'],
        CompressionType.fromValue,
      ),
      compressionLevel: pulumi.decodeOptionalInput(
        map['compressionLevel'],
        pulumi.decodeInt,
      ),
      dest: pulumi.decodeOptionalInput(map['dest'], pulumi.decodeString),
      forceCompression: pulumi.decodeOptionalInput(
        map['forceCompression'],
        pulumi.decodeBool,
      ),
      names: pulumi.decodeOptionalInput(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ociMediaTypes: pulumi.decodeOptionalInput(
        map['ociMediaTypes'],
        pulumi.decodeBool,
      ),
      tar: pulumi.decodeOptionalInput(map['tar'], pulumi.decodeBool),
    );
  }
}
