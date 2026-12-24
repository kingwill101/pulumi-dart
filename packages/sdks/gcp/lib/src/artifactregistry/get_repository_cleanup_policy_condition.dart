// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoryCleanupPolicyCondition({
  /// Match versions newer than a duration.
  required final pulumi.Input<String> newerThan,

  /// Match versions older than a duration.
  required final pulumi.Input<String> olderThan,

  /// Match versions by package prefix. Applied on any prefix match.
  required final pulumi.Input<List<String>> packageNamePrefixes,

  /// Match versions by tag prefix. Applied on any prefix match.
  required final pulumi.Input<List<String>> tagPrefixes,

  /// Match versions by tag status. Default value: "ANY" Possible values: ["TAGGED", "UNTAGGED", "ANY"]
  required final pulumi.Input<String> tagState,

  /// Match versions by version name prefix. Applied on any prefix match.
  required final pulumi.Input<List<String>> versionNamePrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newerThan': newerThan,
      'olderThan': olderThan,
      'packageNamePrefixes': packageNamePrefixes,
      'tagPrefixes': tagPrefixes,
      'tagState': tagState,
      'versionNamePrefixes': versionNamePrefixes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newerThan: pulumi.decodeInput(map['newerThan'], pulumi.decodeString),
      olderThan: pulumi.decodeInput(map['olderThan'], pulumi.decodeString),
      packageNamePrefixes: pulumi.decodeInput(
        map['packageNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagPrefixes: pulumi.decodeInput(
        map['tagPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagState: pulumi.decodeInput(map['tagState'], pulumi.decodeString),
      versionNamePrefixes: pulumi.decodeInput(
        map['versionNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
