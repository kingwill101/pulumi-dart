import 'package:pulumi/pulumi.dart' as pulumi;

import 'dart:core' as core show override;
import 'dart:core';

/// Caching behavior for the requests
enum CacheBehavior(@core.override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bypassCache("BypassCache"),
  override("Override"),
  setIfMissing("SetIfMissing");

  static CacheBehavior fromValue(String value) => switch (value) {
    "BypassCache" => .bypassCache,
    "Override" => .override,
    "SetIfMissing" => .setIfMissing,
    _ => throw ArgumentError('Unknown CacheBehavior value: $value'),
  };
}
