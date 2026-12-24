// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cursor methods for Mongodb query
class const MongoDbCursorMethodsPropertiesResponse({
  /// Specifies the maximum number of documents the server returns. limit() is analogous to the LIMIT statement in a SQL database. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? limit,

  /// Specifies the fields to return in the documents that match the query filter. To return all fields in the matching documents, omit this parameter. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? project,

  /// Specifies the how many documents skipped and where MongoDB begins returning results. This approach may be useful in implementing paginated results. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? skip,

  /// Specifies the order in which the query returns matching documents. Type: string (or Expression with resultType string). Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': ?limit,
      'project': ?project,
      'skip': ?skip,
      'sort': ?sort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptionalInput(map['limit'], (value) => value),
      project: pulumi.decodeOptionalInput(map['project'], (value) => value),
      skip: pulumi.decodeOptionalInput(map['skip'], (value) => value),
      sort: pulumi.decodeOptionalInput(map['sort'], (value) => value),
    );
  }
}
