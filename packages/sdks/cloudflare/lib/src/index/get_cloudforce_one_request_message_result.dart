// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCloudforceOneRequestMessage.
class const GetCloudforceOneRequestMessageResult({
  /// Identifier.
  final String? accountId,

  /// Retrieve mes  ges created after this time.
  final String? after,

  /// Author of message.
  final String? author,

  /// Retrieve messages created before this time.
  final String? before,

  /// Content of message.
  final String? content,

  /// Defines the message creation time.
  final String? created,

  /// UUID.
  final String? id,

  /// Whether the message is a follow-on request.
  final bool? isFollowOnRequest,

  /// Page number of results.
  final int? page,

  /// Number of results per page.
  final int? perPage,

  /// UUID.
  final String? requestId,

  /// Field to sort results by.
  final String? sortBy,

  /// Sort order (asc or desc).
  /// Available values: "asc", "desc".
  final String? sortOrder,

  /// Defines the message last updated time.
  final String? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'after': ?after,
      'author': ?author,
      'before': ?before,
      'content': ?content,
      'created': ?created,
      'id': ?id,
      'isFollowOnRequest': ?isFollowOnRequest,
      'page': ?page,
      'perPage': ?perPage,
      'requestId': ?requestId,
      'sortBy': ?sortBy,
      'sortOrder': ?sortOrder,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      after: pulumi.decodeOptional(map['after'], pulumi.decodeString),
      author: pulumi.decodeOptional(map['author'], pulumi.decodeString),
      before: pulumi.decodeOptional(map['before'], pulumi.decodeString),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isFollowOnRequest: pulumi.decodeOptional(
        map['isFollowOnRequest'],
        pulumi.decodeBool,
      ),
      page: pulumi.decodeOptional(map['page'], pulumi.decodeInt),
      perPage: pulumi.decodeOptional(map['perPage'], pulumi.decodeInt),
      requestId: pulumi.decodeOptional(map['requestId'], pulumi.decodeString),
      sortBy: pulumi.decodeOptional(map['sortBy'], pulumi.decodeString),
      sortOrder: pulumi.decodeOptional(map['sortOrder'], pulumi.decodeString),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
    );
  }
}
