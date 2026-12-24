// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpatialSpecResponse({
  /// The path for which the indexing behavior applies to. Index paths typically start with root and end with wildcard (/path/*)
  final pulumi.Input<String?>? path,

  /// List of path's spatial type
  final pulumi.Input<List<String>?>? types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': ?path, 'types': ?types};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
