// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryCleanupPolicyMostRecentVersions({
  /// Minimum number of versions to keep.
  final pulumi.Input<int?>? keepCount,

  /// Match versions by package prefix. Applied on any prefix match.
  final pulumi.Input<List<String>?>? packageNamePrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keepCount': ?keepCount,
      'packageNamePrefixes': ?packageNamePrefixes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keepCount: pulumi.decodeOptionalInput(map['keepCount'], pulumi.decodeInt),
      packageNamePrefixes: pulumi.decodeOptionalInput(
        map['packageNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
