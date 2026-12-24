// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_mode.dart';

/// Recommended for use with GitHub Actions workflows.
///
/// An action like `crazy-max/ghaction-github-runtime` is recommended to expose
/// appropriate credentials to your GitHub workflow.
class CacheToGitHubActions {
  /// Ignore errors caused by failed cache exports.
  final pulumi.Input<bool?>? ignoreError;

  /// The cache mode to use. Defaults to `min`.
  final pulumi.Input<CacheMode?>? mode;

  /// The scope to use for cache keys. Defaults to `buildkit`.
  ///
  /// This should be set if building and caching multiple images in one
  /// workflow, otherwise caches will overwrite each other.
  final pulumi.Input<String?>? scope;

  /// Creates a new [CacheToGitHubActions].
  /// [ignoreError] Ignore errors caused by failed cache exports.
  /// [mode] The cache mode to use. Defaults to `min`.
  /// [scope] The scope to use for cache keys. Defaults to `buildkit`.
  new({
    pulumi.Input<bool?>? ignoreError,
    pulumi.Input<CacheMode?>? mode,
    pulumi.Input<String?>? scope,
  }) : ignoreError = ignoreError ?? pulumi.Input.fromValue(false),
       mode = mode ?? pulumi.Input.fromValue(CacheMode.fromValue('min')),
       scope = scope ?? pulumi.Input.fromValue('buildkit');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreError': ?ignoreError,
      'mode': ?pulumi.Input.mapOptionalInputValue<CacheMode, String>(
        mode,
        (value) => value.wireValue,
      ),
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreError: pulumi.decodeOptionalInput(
        map['ignoreError'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeEnumOptionalInput(map['mode'], CacheMode.fromValue),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
