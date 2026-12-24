// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compression_type.dart';

class ExportRegistry {
  /// Attach an arbitrary key/value annotation to the image.
  final pulumi.Input<Map<String, String>?>? annotations;

  /// The compression type to use.
  final pulumi.Input<CompressionType?>? compression;

  /// Compression level from 0 to 22.
  final pulumi.Input<int?>? compressionLevel;

  /// Name image with `prefix@&lt;digest&gt;`, used for anonymous images.
  final pulumi.Input<String?>? danglingNamePrefix;

  /// Forcefully apply compression.
  final pulumi.Input<bool?>? forceCompression;

  /// Allow pushing to an insecure registry.
  final pulumi.Input<bool?>? insecure;

  /// Add additional canonical name (`name@&lt;digest&gt;`).
  final pulumi.Input<bool?>? nameCanonical;

  /// Specify images names to export. This is overridden if tags are already specified.
  final pulumi.Input<List<String>?>? names;

  /// Use OCI media types in exporter manifests.
  final pulumi.Input<bool?>? ociMediaTypes;

  /// Push after creating the image. Defaults to `true`.
  final pulumi.Input<bool?>? push;

  /// Push image without name.
  final pulumi.Input<bool?>? pushByDigest;

  /// Store resulting images to the worker's image store and ensure all of
  /// its blobs are in the content store.
  ///
  /// Defaults to `true`.
  ///
  /// Ignored if the worker doesn't have image store (when using OCI workers,
  /// for example).
  final pulumi.Input<bool?>? store;

  /// Unpack image after creation (for use with containerd). Defaults to
  /// `false`.
  final pulumi.Input<bool?>? unpack;

  /// Creates a new [ExportRegistry].
  /// [annotations] Attach an arbitrary key/value annotation to the image.
  /// [compression] The compression type to use.
  /// [compressionLevel] Compression level from 0 to 22.
  /// [danglingNamePrefix] Name image with `prefix@&lt;digest&gt;`, used for anonymous images.
  /// [forceCompression] Forcefully apply compression.
  /// [insecure] Allow pushing to an insecure registry.
  /// [nameCanonical] Add additional canonical name (`name@&lt;digest&gt;`).
  /// [names] Specify images names to export. This is overridden if tags are already specified.
  /// [ociMediaTypes] Use OCI media types in exporter manifests.
  /// [push] Push after creating the image. Defaults to `true`.
  /// [pushByDigest] Push image without name.
  /// [store] Store resulting images to the worker's image store and ensure all of
  /// [unpack] Unpack image after creation (for use with containerd). Defaults to
  new({
    this.annotations,
    pulumi.Input<CompressionType?>? compression,
    pulumi.Input<int?>? compressionLevel,
    this.danglingNamePrefix,
    pulumi.Input<bool?>? forceCompression,
    this.insecure,
    this.nameCanonical,
    this.names,
    pulumi.Input<bool?>? ociMediaTypes,
    pulumi.Input<bool?>? push,
    this.pushByDigest,
    pulumi.Input<bool?>? store,
    this.unpack,
  }) : compression =
           compression ??
           pulumi.Input.fromValue(CompressionType.fromValue('gzip')),
       compressionLevel = compressionLevel ?? pulumi.Input.fromValue(0),
       forceCompression = forceCompression ?? pulumi.Input.fromValue(false),
       ociMediaTypes = ociMediaTypes ?? pulumi.Input.fromValue(false),
       push = push ?? pulumi.Input.fromValue(true),
       store = store ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'compression':
          ?pulumi.Input.mapOptionalInputValue<CompressionType, String>(
            compression,
            (value) => value.wireValue,
          ),
      'compressionLevel': ?compressionLevel,
      'danglingNamePrefix': ?danglingNamePrefix,
      'forceCompression': ?forceCompression,
      'insecure': ?insecure,
      'nameCanonical': ?nameCanonical,
      'names': ?names,
      'ociMediaTypes': ?ociMediaTypes,
      'push': ?push,
      'pushByDigest': ?pushByDigest,
      'store': ?store,
      'unpack': ?unpack,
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
      danglingNamePrefix: pulumi.decodeOptionalInput(
        map['danglingNamePrefix'],
        pulumi.decodeString,
      ),
      forceCompression: pulumi.decodeOptionalInput(
        map['forceCompression'],
        pulumi.decodeBool,
      ),
      insecure: pulumi.decodeOptionalInput(map['insecure'], pulumi.decodeBool),
      nameCanonical: pulumi.decodeOptionalInput(
        map['nameCanonical'],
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
      push: pulumi.decodeOptionalInput(map['push'], pulumi.decodeBool),
      pushByDigest: pulumi.decodeOptionalInput(
        map['pushByDigest'],
        pulumi.decodeBool,
      ),
      store: pulumi.decodeOptionalInput(map['store'], pulumi.decodeBool),
      unpack: pulumi.decodeOptionalInput(map['unpack'], pulumi.decodeBool),
    );
  }
}
