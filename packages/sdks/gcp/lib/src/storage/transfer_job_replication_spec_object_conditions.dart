// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobReplicationSpecObjectConditions({
  /// `excludePrefixes` must follow the requirements described for `includePrefixes`. See [Requirements](https://cloud.google.com/storage-transfer/docs/reference/rest/v1/TransferSpec#ObjectConditions).
  final pulumi.Input<List<String>?>? excludePrefixes,

  /// If `includePrefixes` is specified, objects that satisfy the object conditions must have names that start with one of the `includePrefixes` and that do not start with any of the `excludePrefixes`. If `includePrefixes` is not specified, all objects except those that have names starting with one of the `excludePrefixes` must satisfy the object conditions. See [Requirements](https://cloud.google.com/storage-transfer/docs/reference/rest/v1/TransferSpec#ObjectConditions).
  final pulumi.Input<List<String>?>? includePrefixes,

  /// If specified, only objects with a "last modification time" before this timestamp and objects that don't have a "last modification time" are transferred. A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? lastModifiedBefore,

  /// If specified, only objects with a "last modification time" on or after this timestamp and objects that don't have a "last modification time" are transferred. A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? lastModifiedSince,

  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? maxTimeElapsedSinceLastModification,

  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? minTimeElapsedSinceLastModification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludePrefixes': ?excludePrefixes,
      'includePrefixes': ?includePrefixes,
      'lastModifiedBefore': ?lastModifiedBefore,
      'lastModifiedSince': ?lastModifiedSince,
      'maxTimeElapsedSinceLastModification':
          ?maxTimeElapsedSinceLastModification,
      'minTimeElapsedSinceLastModification':
          ?minTimeElapsedSinceLastModification,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludePrefixes: pulumi.decodeOptionalInput(
        map['excludePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includePrefixes: pulumi.decodeOptionalInput(
        map['includePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastModifiedBefore: pulumi.decodeOptionalInput(
        map['lastModifiedBefore'],
        pulumi.decodeString,
      ),
      lastModifiedSince: pulumi.decodeOptionalInput(
        map['lastModifiedSince'],
        pulumi.decodeString,
      ),
      maxTimeElapsedSinceLastModification: pulumi.decodeOptionalInput(
        map['maxTimeElapsedSinceLastModification'],
        pulumi.decodeString,
      ),
      minTimeElapsedSinceLastModification: pulumi.decodeOptionalInput(
        map['minTimeElapsedSinceLastModification'],
        pulumi.decodeString,
      ),
    );
  }
}
