// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_mode.dart';

class CacheToS3 {
  /// Defaults to `$AWS_ACCESS_KEY_ID`.
  final pulumi.Input<String?>? accessKeyId;

  /// Prefix to prepend to blob filenames.
  final pulumi.Input<String?>? blobsPrefix;

  /// Name of the S3 bucket.
  final pulumi.Input<String> bucket;

  /// Endpoint of the S3 bucket.
  final pulumi.Input<String?>? endpointUrl;

  /// Ignore errors caused by failed cache exports.
  final pulumi.Input<bool?>? ignoreError;

  /// Prefix to prepend on manifest filenames.
  final pulumi.Input<String?>? manifestsPrefix;

  /// The cache mode to use. Defaults to `min`.
  final pulumi.Input<CacheMode?>? mode;

  /// Name of the cache image.
  final pulumi.Input<String?>? name;

  /// The geographic location of the bucket. Defaults to `$AWS_REGION`.
  final pulumi.Input<String> region;

  /// Defaults to `$AWS_SECRET_ACCESS_KEY`.
  final pulumi.Input<String?>? secretAccessKey;

  /// Defaults to `$AWS_SESSION_TOKEN`.
  final pulumi.Input<String?>? sessionToken;

  /// Uses `bucket` in the URL instead of hostname when `true`.
  final pulumi.Input<bool?>? usePathStyle;

  /// Creates a new [CacheToS3].
  /// [accessKeyId] Defaults to `$AWS_ACCESS_KEY_ID`.
  /// [blobsPrefix] Prefix to prepend to blob filenames.
  /// [bucket] Name of the S3 bucket.
  /// [endpointUrl] Endpoint of the S3 bucket.
  /// [ignoreError] Ignore errors caused by failed cache exports.
  /// [manifestsPrefix] Prefix to prepend on manifest filenames.
  /// [mode] The cache mode to use. Defaults to `min`.
  /// [name] Name of the cache image.
  /// [region] The geographic location of the bucket. Defaults to `$AWS_REGION`.
  /// [secretAccessKey] Defaults to `$AWS_SECRET_ACCESS_KEY`.
  /// [sessionToken] Defaults to `$AWS_SESSION_TOKEN`.
  /// [usePathStyle] Uses `bucket` in the URL instead of hostname when `true`.
  new({
    pulumi.Input<String?>? accessKeyId,
    this.blobsPrefix,
    required this.bucket,
    this.endpointUrl,
    pulumi.Input<bool?>? ignoreError,
    this.manifestsPrefix,
    pulumi.Input<CacheMode?>? mode,
    this.name,
    pulumi.Input<String>? region,
    pulumi.Input<String?>? secretAccessKey,
    pulumi.Input<String?>? sessionToken,
    this.usePathStyle,
  }) : accessKeyId = accessKeyId ?? pulumi.Input.fromValue(''),
       ignoreError = ignoreError ?? pulumi.Input.fromValue(false),
       mode = mode ?? pulumi.Input.fromValue(CacheMode.fromValue('min')),
       region = region ?? pulumi.Input.fromValue(''),
       secretAccessKey = secretAccessKey ?? pulumi.Input.fromValue(''),
       sessionToken = sessionToken ?? pulumi.Input.fromValue('');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'blobsPrefix': ?blobsPrefix,
      'bucket': bucket,
      'endpointUrl': ?endpointUrl,
      'ignoreError': ?ignoreError,
      'manifestsPrefix': ?manifestsPrefix,
      'mode': ?pulumi.Input.mapOptionalInputValue<CacheMode, String>(
        mode,
        (value) => value.wireValue,
      ),
      'name': ?name,
      'region': region,
      'secretAccessKey': ?secretAccessKey,
      'sessionToken': ?sessionToken,
      'usePathStyle': ?usePathStyle,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeOptionalInput(
        map['accessKeyId'],
        pulumi.decodeString,
      ),
      blobsPrefix: pulumi.decodeOptionalInput(
        map['blobsPrefix'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      endpointUrl: pulumi.decodeOptionalInput(
        map['endpointUrl'],
        pulumi.decodeString,
      ),
      ignoreError: pulumi.decodeOptionalInput(
        map['ignoreError'],
        pulumi.decodeBool,
      ),
      manifestsPrefix: pulumi.decodeOptionalInput(
        map['manifestsPrefix'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeEnumOptionalInput(map['mode'], CacheMode.fromValue),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      secretAccessKey: pulumi.decodeOptionalInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
      sessionToken: pulumi.decodeOptionalInput(
        map['sessionToken'],
        pulumi.decodeString,
      ),
      usePathStyle: pulumi.decodeOptionalInput(
        map['usePathStyle'],
        pulumi.decodeBool,
      ),
    );
  }
}
