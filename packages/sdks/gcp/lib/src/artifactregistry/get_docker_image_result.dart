// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDockerImage.
class const GetDockerImageResult({
  /// The time, as a RFC 3339 string, this image was built.
  final String? buildTime,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? imageName,

  /// Calculated size of the image in bytes.
  final String? imageSizeBytes,
  final String? location,

  /// Media type of this image, e.g. `application/vnd.docker.distribution.manifest.v2+json`.
  final String? mediaType,

  /// The fully qualified name of the fetched image.  This name has the form: `projects/{{project}}/locations/{{location}}/repository/{{repository_id}}/dockerImages/{{docker_image}}`. For example,
  /// ```
  /// projects/test-project/locations/us-west4/repositories/test-repo/dockerImages/nginx@sha256:e9954c1fc875017be1c3e36eca16be2d9e9bccc4bf072163515467d6a823c7cf
  /// ```
  final String? name,
  final String? project,
  final String? repositoryId,

  /// The URI to access the image.  For example,
  /// ```
  /// us-west4-docker.pkg.dev/test-project/test-repo/nginx@sha256:e9954c1fc875017be1c3e36eca16be2d9e9bccc4bf072163515467d6a823c7cf
  /// ```
  final String? selfLink,

  /// A list of all tags associated with the image.
  final List<String>? tags,

  /// The time, as a RFC 3339 string, this image was updated.
  final String? updateTime,

  /// The time, as a RFC 3339 string, the image was uploaded. For example, `2014-10-02T15:01:23.045123456Z`.
  final String? uploadTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildTime': ?buildTime,
      'id': ?id,
      'imageName': ?imageName,
      'imageSizeBytes': ?imageSizeBytes,
      'location': ?location,
      'mediaType': ?mediaType,
      'name': ?name,
      'project': ?project,
      'repositoryId': ?repositoryId,
      'selfLink': ?selfLink,
      'tags': ?tags,
      'updateTime': ?updateTime,
      'uploadTime': ?uploadTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildTime: pulumi.decodeOptional(map['buildTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageName: pulumi.decodeOptional(map['imageName'], pulumi.decodeString),
      imageSizeBytes: pulumi.decodeOptional(
        map['imageSizeBytes'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mediaType: pulumi.decodeOptional(map['mediaType'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      uploadTime: pulumi.decodeOptional(map['uploadTime'], pulumi.decodeString),
    );
  }
}
