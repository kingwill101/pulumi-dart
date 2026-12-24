// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDockerImagesDockerImage({
  /// The time, as a RFC 3339 string, this image was built.
  required final pulumi.Input<String> buildTime,

  /// Extracted short name of the image (last part of `name`, without tag or digest). For example, from `.../nginx@sha256:...` → `nginx`.
  required final pulumi.Input<String> imageName,

  /// Calculated size of the image in bytes.
  required final pulumi.Input<String> imageSizeBytes,

  /// Media type of this image, e.g. `application/vnd.docker.distribution.manifest.v2+json`.
  required final pulumi.Input<String> mediaType,

  /// The fully qualified name of the fetched image.  This name has the form: `projects/{{project}}/locations/{{location}}/repository/{{repository_id}}/dockerImages/{{docker_image}}`. For example, `projects/test-project/locations/us-west4/repositories/test-repo/dockerImages/nginx@sha256:e9954c1fc875017be1c3e36eca16be2d9e9bccc4bf072163515467d6a823c7cf`
  required final pulumi.Input<String> name,

  /// The URI to access the image.  For example, `us-west4-docker.pkg.dev/test-project/test-repo/nginx@sha256:e9954c1fc875017be1c3e36eca16be2d9e9bccc4bf072163515467d6a823c7cf`
  required final pulumi.Input<String> selfLink,

  /// A list of all tags associated with the image.
  required final pulumi.Input<List<String>> tags,

  /// The time, as a RFC 3339 string, this image was updated.
  required final pulumi.Input<String> updateTime,

  /// The time, as a RFC 3339 string, the image was uploaded. For example, `2014-10-02T15:01:23.045123456Z`.
  required final pulumi.Input<String> uploadTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildTime': buildTime,
      'imageName': imageName,
      'imageSizeBytes': imageSizeBytes,
      'mediaType': mediaType,
      'name': name,
      'selfLink': selfLink,
      'tags': tags,
      'updateTime': updateTime,
      'uploadTime': uploadTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildTime: pulumi.decodeInput(map['buildTime'], pulumi.decodeString),
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      imageSizeBytes: pulumi.decodeInput(
        map['imageSizeBytes'],
        pulumi.decodeString,
      ),
      mediaType: pulumi.decodeInput(map['mediaType'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
      uploadTime: pulumi.decodeInput(map['uploadTime'], pulumi.decodeString),
    );
  }
}
