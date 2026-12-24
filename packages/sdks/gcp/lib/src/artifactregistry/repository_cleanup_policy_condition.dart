// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryCleanupPolicyCondition({
  /// Match versions newer than a duration.
  final pulumi.Input<String?>? newerThan,

  /// Match versions older than a duration.
  final pulumi.Input<String?>? olderThan,

  /// Match versions by package prefix. Applied on any prefix match.
  final pulumi.Input<List<String>?>? packageNamePrefixes,

  /// Match versions by tag prefix. Applied on any prefix match.
  final pulumi.Input<List<String>?>? tagPrefixes,

  /// Match versions by tag status.
  /// Default value is `ANY`.
  /// Possible values are: `TAGGED`, `UNTAGGED`, `ANY`.
  final pulumi.Input<String?>? tagState,

  /// Match versions by version name prefix. Applied on any prefix match.
  final pulumi.Input<List<String>?>? versionNamePrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newerThan': ?newerThan,
      'olderThan': ?olderThan,
      'packageNamePrefixes': ?packageNamePrefixes,
      'tagPrefixes': ?tagPrefixes,
      'tagState': ?tagState,
      'versionNamePrefixes': ?versionNamePrefixes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newerThan: pulumi.decodeOptionalInput(
        map['newerThan'],
        pulumi.decodeString,
      ),
      olderThan: pulumi.decodeOptionalInput(
        map['olderThan'],
        pulumi.decodeString,
      ),
      packageNamePrefixes: pulumi.decodeOptionalInput(
        map['packageNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagPrefixes: pulumi.decodeOptionalInput(
        map['tagPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagState: pulumi.decodeOptionalInput(
        map['tagState'],
        pulumi.decodeString,
      ),
      versionNamePrefixes: pulumi.decodeOptionalInput(
        map['versionNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
