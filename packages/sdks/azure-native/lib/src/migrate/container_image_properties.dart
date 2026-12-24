// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acrproperties.dart';

/// Class for container image properties.
class const ContainerImageProperties({
  /// Gets or sets the dockerfile for the container image.
  final pulumi.Input<String?>? dockerfile,

  /// Gets or sets the container image name.
  final pulumi.Input<String?>? imageName,

  /// Gets or sets the container image tag.
  final pulumi.Input<String?>? imageTag,

  /// Class for ACR Properties.
  final pulumi.Input<ACRProperties?>? registryProperties,

  /// Gets or sets the RunId.
  final pulumi.Input<String?>? runId,

  /// Gets or sets the RunStatus.
  final pulumi.Input<String?>? runStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockerfile': ?dockerfile,
      'imageName': ?imageName,
      'imageTag': ?imageTag,
      'registryProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ACRProperties,
            Map<String, dynamic>
          >(registryProperties, (value) => value.toMap()),
      'runId': ?runId,
      'runStatus': ?runStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dockerfile: pulumi.decodeOptionalInput(
        map['dockerfile'],
        pulumi.decodeString,
      ),
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      imageTag: pulumi.decodeOptionalInput(
        map['imageTag'],
        pulumi.decodeString,
      ),
      registryProperties: pulumi.decodeOptionalObjectInput(
        map['registryProperties'],
        ACRProperties.fromMap,
      ),
      runId: pulumi.decodeOptionalInput(map['runId'], pulumi.decodeString),
      runStatus: pulumi.decodeOptionalInput(
        map['runStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
