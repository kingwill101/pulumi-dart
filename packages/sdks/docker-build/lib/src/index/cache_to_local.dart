// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_mode.dart';
import 'compression_type.dart';

class CacheToLocal {
  /// The compression type to use.
  final pulumi.Input<CompressionType?>? compression;

  /// Compression level from 0 to 22.
  final pulumi.Input<int?>? compressionLevel;

  /// Path of the local directory to export the cache.
  final pulumi.Input<String> dest;

  /// Forcefully apply compression.
  final pulumi.Input<bool?>? forceCompression;

  /// Ignore errors caused by failed cache exports.
  final pulumi.Input<bool?>? ignoreError;

  /// The cache mode to use. Defaults to `min`.
  final pulumi.Input<CacheMode?>? mode;

  /// Creates a new [CacheToLocal].
  /// [compression] The compression type to use.
  /// [compressionLevel] Compression level from 0 to 22.
  /// [dest] Path of the local directory to export the cache.
  /// [forceCompression] Forcefully apply compression.
  /// [ignoreError] Ignore errors caused by failed cache exports.
  /// [mode] The cache mode to use. Defaults to `min`.
  new({
    pulumi.Input<CompressionType?>? compression,
    pulumi.Input<int?>? compressionLevel,
    required this.dest,
    pulumi.Input<bool?>? forceCompression,
    pulumi.Input<bool?>? ignoreError,
    pulumi.Input<CacheMode?>? mode,
  }) : compression =
           compression ??
           pulumi.Input.fromValue(CompressionType.fromValue('gzip')),
       compressionLevel = compressionLevel ?? pulumi.Input.fromValue(0),
       forceCompression = forceCompression ?? pulumi.Input.fromValue(false),
       ignoreError = ignoreError ?? pulumi.Input.fromValue(false),
       mode = mode ?? pulumi.Input.fromValue(CacheMode.fromValue('min'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression':
          ?pulumi.Input.mapOptionalInputValue<CompressionType, String>(
            compression,
            (value) => value.wireValue,
          ),
      'compressionLevel': ?compressionLevel,
      'dest': dest,
      'forceCompression': ?forceCompression,
      'ignoreError': ?ignoreError,
      'mode': ?pulumi.Input.mapOptionalInputValue<CacheMode, String>(
        mode,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeEnumOptionalInput(
        map['compression'],
        CompressionType.fromValue,
      ),
      compressionLevel: pulumi.decodeOptionalInput(
        map['compressionLevel'],
        pulumi.decodeInt,
      ),
      dest: pulumi.decodeInput(map['dest'], pulumi.decodeString),
      forceCompression: pulumi.decodeOptionalInput(
        map['forceCompression'],
        pulumi.decodeBool,
      ),
      ignoreError: pulumi.decodeOptionalInput(
        map['ignoreError'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeEnumOptionalInput(map['mode'], CacheMode.fromValue),
    );
  }
}
