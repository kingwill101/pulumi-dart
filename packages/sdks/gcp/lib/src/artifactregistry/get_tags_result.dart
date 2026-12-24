// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tags_tag.dart';

/// Result data returned by getTags.
class const GetTagsResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? packageName,
  final String? project,
  final String? repositoryId,

  /// A list of all retrieved Artifact Registry tags. Structure is defined below.
  final List<GetTagsTag>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'location': ?location,
      'packageName': ?packageName,
      'project': ?project,
      'repositoryId': ?repositoryId,
      'tags': ?switch (tags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTagsTag, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      packageName: pulumi.decodeOptional(
        map['packageName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, GetTagsTag.fromMap),
      ),
    );
  }
}
