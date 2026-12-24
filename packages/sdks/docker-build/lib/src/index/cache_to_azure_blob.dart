// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_mode.dart';

class CacheToAzureBlob {
  /// Base URL of the storage account.
  final pulumi.Input<String?>? accountUrl;

  /// Ignore errors caused by failed cache exports.
  final pulumi.Input<bool?>? ignoreError;

  /// The cache mode to use. Defaults to `min`.
  final pulumi.Input<CacheMode?>? mode;

  /// The name of the cache image.
  final pulumi.Input<String> name;

  /// Blob storage account key.
  final pulumi.Input<String?>? secretAccessKey;

  /// Creates a new [CacheToAzureBlob].
  /// [accountUrl] Base URL of the storage account.
  /// [ignoreError] Ignore errors caused by failed cache exports.
  /// [mode] The cache mode to use. Defaults to `min`.
  /// [name] The name of the cache image.
  /// [secretAccessKey] Blob storage account key.
  new({
    this.accountUrl,
    pulumi.Input<bool?>? ignoreError,
    pulumi.Input<CacheMode?>? mode,
    required this.name,
    this.secretAccessKey,
  }) : ignoreError = ignoreError ?? pulumi.Input.fromValue(false),
       mode = mode ?? pulumi.Input.fromValue(CacheMode.fromValue('min'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountUrl': ?accountUrl,
      'ignoreError': ?ignoreError,
      'mode': ?pulumi.Input.mapOptionalInputValue<CacheMode, String>(
        mode,
        (value) => value.wireValue,
      ),
      'name': name,
      'secretAccessKey': ?secretAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountUrl: pulumi.decodeOptionalInput(
        map['accountUrl'],
        pulumi.decodeString,
      ),
      ignoreError: pulumi.decodeOptionalInput(
        map['ignoreError'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeEnumOptionalInput(map['mode'], CacheMode.fromValue),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secretAccessKey: pulumi.decodeOptionalInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
