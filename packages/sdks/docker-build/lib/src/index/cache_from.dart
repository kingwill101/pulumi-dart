// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_from_azure_blob.dart';
import 'cache_from_git_hub_actions.dart';
import 'cache_from_local.dart';
import 'cache_from_registry.dart';
import 'cache_from_s3.dart';

class const CacheFrom({
  /// Upload build caches to Azure's blob storage service.
  final pulumi.Input<CacheFromAzureBlob?>? azblob,

  /// When `true` this entry will be excluded. Defaults to `false`.
  final pulumi.Input<bool?>? disabled,

  /// Recommended for use with GitHub Actions workflows.
  ///
  /// An action like `crazy-max/ghaction-github-runtime` is recommended to
  /// expose appropriate credentials to your GitHub workflow.
  final pulumi.Input<CacheFromGitHubActions?>? gha,

  /// A simple backend which caches images on your local filesystem.
  final pulumi.Input<CacheFromLocal?>? local,

  /// A raw string as you would provide it to the Docker CLI (e.g.,
  /// `type=inline`).
  final pulumi.Input<String?>? raw,

  /// Upload build caches to remote registries.
  final pulumi.Input<CacheFromRegistry?>? registry,

  /// Upload build caches to AWS S3 or an S3-compatible services such as
  /// MinIO.
  final pulumi.Input<CacheFromS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azblob':
          ?pulumi.Input.mapOptionalInputValue<
            CacheFromAzureBlob,
            Map<String, dynamic>
          >(azblob, (value) => value.toMap()),
      'disabled': ?disabled,
      'gha':
          ?pulumi.Input.mapOptionalInputValue<
            CacheFromGitHubActions,
            Map<String, dynamic>
          >(gha, (value) => value.toMap()),
      'local':
          ?pulumi.Input.mapOptionalInputValue<
            CacheFromLocal,
            Map<String, dynamic>
          >(local, (value) => value.toMap()),
      'raw': ?raw,
      'registry':
          ?pulumi.Input.mapOptionalInputValue<
            CacheFromRegistry,
            Map<String, dynamic>
          >(registry, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            CacheFromS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azblob: pulumi.decodeOptionalObjectInput(
        map['azblob'],
        CacheFromAzureBlob.fromMap,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      gha: pulumi.decodeOptionalObjectInput(
        map['gha'],
        CacheFromGitHubActions.fromMap,
      ),
      local: pulumi.decodeOptionalObjectInput(
        map['local'],
        CacheFromLocal.fromMap,
      ),
      raw: pulumi.decodeOptionalInput(map['raw'], pulumi.decodeString),
      registry: pulumi.decodeOptionalObjectInput(
        map['registry'],
        CacheFromRegistry.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(map['s3'], CacheFromS3.fromMap),
    );
  }
}
