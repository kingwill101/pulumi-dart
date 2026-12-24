// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoryCleanupPolicyMostRecentVersion({
  /// Minimum number of versions to keep.
  required final pulumi.Input<int> keepCount,

  /// Match versions by package prefix. Applied on any prefix match.
  required final pulumi.Input<List<String>> packageNamePrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keepCount': keepCount,
      'packageNamePrefixes': packageNamePrefixes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keepCount: pulumi.decodeInput(map['keepCount'], pulumi.decodeInt),
      packageNamePrefixes: pulumi.decodeInput(
        map['packageNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
