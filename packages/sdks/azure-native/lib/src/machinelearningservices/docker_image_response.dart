// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_image_platform_response.dart';

/// Class to represent configuration settings for Docker Build
class const DockerImageResponse({
  /// [Required] Image name of a custom base image.
  /// &lt;seealso href="https://docs.microsoft.com/en-us/azure/machine-learning/how-to-deploy-custom-docker-image#use-a-custom-base-image" /&gt;
  required final pulumi.Input<String> dockerImageUri,

  /// Enum to determine docker specification type. Must be either Build or Image.
  /// Expected value is 'Image'.
  required final pulumi.Input<String> dockerSpecificationType,

  /// The platform information of the docker image.
  final pulumi.Input<DockerImagePlatformResponse?>? platform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockerImageUri': dockerImageUri,
      'dockerSpecificationType': dockerSpecificationType,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            DockerImagePlatformResponse,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dockerImageUri: pulumi.decodeInput(
        map['dockerImageUri'],
        pulumi.decodeString,
      ),
      dockerSpecificationType: pulumi.decodeInput(
        map['dockerSpecificationType'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptionalObjectInput(
        map['platform'],
        DockerImagePlatformResponse.fromMap,
      ),
    );
  }
}
