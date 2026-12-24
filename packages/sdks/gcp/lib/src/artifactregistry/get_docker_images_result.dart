// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_docker_images_docker_image.dart';

/// Result data returned by getDockerImages.
class const GetDockerImagesResult({
  /// A list of all retrieved Artifact Registry Docker images. Structure is defined below.
  final List<GetDockerImagesDockerImage>? dockerImages,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
  final String? repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockerImages': ?switch (dockerImages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDockerImagesDockerImage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'project': ?project,
      'repositoryId': ?repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dockerImages: pulumi.decodeOptional(
        map['dockerImages'],
        (value) =>
            pulumi.decodeObjectList(value, GetDockerImagesDockerImage.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
