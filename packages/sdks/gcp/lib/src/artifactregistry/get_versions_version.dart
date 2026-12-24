// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_versions_version_related_tag.dart';

class const GetVersionsVersion({
  /// Client specified annotations.
  required final pulumi.Input<Map<String, String>> annotations,

  /// The time, as a RFC 3339 string, this package was created.
  required final pulumi.Input<String> createTime,

  /// Description of the version, as specified in its metadata.
  required final pulumi.Input<String> description,

  /// The name of the version, for example: `projects/p1/locations/us-central1/repositories/repo1/packages/pkg1/versions/version1`. If the package part contains slashes, the slashes are escaped.
  required final pulumi.Input<String> name,

  /// A list of related tags. Will contain up to 100 tags that reference this version.
  required final pulumi.Input<List<GetVersionsVersionRelatedTag>> relatedTags,

  /// The time, as a RFC 3339 string, this package was last updated. This includes publishing a new version of the package.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'createTime': createTime,
      'description': description,
      'name': name,
      'relatedTags':
          pulumi.Input.mapInputValue<
            List<GetVersionsVersionRelatedTag>,
            List<Map<String, dynamic>>
          >(
            relatedTags,
            (value) =>
                pulumi.Input.encodeList<
                  GetVersionsVersionRelatedTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      relatedTags: pulumi.decodeInput(
        map['relatedTags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVersionsVersionRelatedTag.fromMap,
        ),
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
