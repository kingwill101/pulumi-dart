// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_image_platform_response.dart';

/// Class to represent configuration settings for Docker Build
class const DockerBuildResponse({
  /// Path to a snapshot of the Docker Context. This property is only valid if Dockerfile is specified.
  /// The path is relative to the asset path which must contain a single Blob URI value.
  /// &lt;seealso href="https://docs.docker.com/engine/context/working-with-contexts/" /&gt;
  final pulumi.Input<String?>? context,

  /// Enum to determine docker specification type. Must be either Build or Image.
  /// Expected value is 'Build'.
  required final pulumi.Input<String> dockerSpecificationType,

  /// [Required] Docker command line instructions to assemble an image.
  /// &lt;seealso href="https://repo2docker.readthedocs.io/en/latest/config_files.html#dockerfile-advanced-environments" /&gt;
  required final pulumi.Input<String> dockerfile,

  /// The platform information of the docker image.
  final pulumi.Input<DockerImagePlatformResponse?>? platform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'dockerSpecificationType': dockerSpecificationType,
      'dockerfile': dockerfile,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            DockerImagePlatformResponse,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      dockerSpecificationType: pulumi.decodeInput(
        map['dockerSpecificationType'],
        pulumi.decodeString,
      ),
      dockerfile: pulumi.decodeInput(map['dockerfile'], pulumi.decodeString),
      platform: pulumi.decodeOptionalObjectInput(
        map['platform'],
        DockerImagePlatformResponse.fromMap,
      ),
    );
  }
}
