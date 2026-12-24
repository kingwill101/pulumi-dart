// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_content_response.dart';

/// Result data returned by getSavedQuery.
class const GetSavedQueryResult({
  /// The query content.
  final QueryContentResponse? content,

  /// The create time of this saved query.
  final String? createTime,

  /// The account's email address who has created this saved query.
  final String? creator,

  /// The description of this saved query. This value should be fewer than 255 characters.
  final String? description,

  /// Labels applied on the resource. This value should not contain more than 10 entries. The key and value of each entry must be non-empty and fewer than 64 characters.
  final Map<String, String>? labels,

  /// The last update time of this saved query.
  final String? lastUpdateTime,

  /// The account's email address who has updated this saved query most recently.
  final String? lastUpdater,

  /// The resource name of the saved query. The format must be: * projects/project_number/savedQueries/saved_query_id * folders/folder_number/savedQueries/saved_query_id * organizations/organization_number/savedQueries/saved_query_id
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content?.toMap(),
      'createTime': ?createTime,
      'creator': ?creator,
      'description': ?description,
      'labels': ?labels,
      'lastUpdateTime': ?lastUpdateTime,
      'lastUpdater': ?lastUpdater,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeNullableObject(
        map['content'],
        QueryContentResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastUpdateTime: pulumi.decodeOptional(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      lastUpdater: pulumi.decodeOptional(
        map['lastUpdater'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
