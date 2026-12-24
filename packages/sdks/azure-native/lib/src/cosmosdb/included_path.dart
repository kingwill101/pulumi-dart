// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'indexes.dart';

/// The paths that are included in indexing
class const IncludedPath({
  /// List of indexes for this path
  final pulumi.Input<List<Indexes>?>? indexes,

  /// The path for which the indexing behavior applies to. Index paths typically start with root and end with wildcard (/path/*)
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Indexes>,
            List<Map<String, dynamic>>
          >(
            indexes,
            (value) => pulumi.Input.encodeList<Indexes, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexes: pulumi.decodeOptionalInput(
        map['indexes'],
        (value) => pulumi.decodeObjectList(value, Indexes.fromMap),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
