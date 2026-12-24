// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters of the search job that initiated this table.
class const SearchResults({
  /// Search job Description.
  final pulumi.Input<String?>? description,

  /// The timestamp to end the search by (UTC)
  final pulumi.Input<String?>? endSearchTime,

  /// Limit the search job to return up to specified number of rows.
  final pulumi.Input<int?>? limit,

  /// Search job query.
  final pulumi.Input<String?>? query,

  /// The timestamp to start the search from (UTC)
  final pulumi.Input<String?>? startSearchTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'endSearchTime': ?endSearchTime,
      'limit': ?limit,
      'query': ?query,
      'startSearchTime': ?startSearchTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endSearchTime: pulumi.decodeOptionalInput(
        map['endSearchTime'],
        pulumi.decodeString,
      ),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      startSearchTime: pulumi.decodeOptionalInput(
        map['startSearchTime'],
        pulumi.decodeString,
      ),
    );
  }
}
