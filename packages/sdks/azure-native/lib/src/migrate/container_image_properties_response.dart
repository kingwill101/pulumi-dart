// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acrproperties_response.dart';

/// Class for container image properties.
class const ContainerImagePropertiesResponse({
  /// Gets or sets the dockerfile for the container image.
  final pulumi.Input<String?>? dockerfile,

  /// Gets the ID.
  required final pulumi.Input<String> id,

  /// Gets or sets the container image name.
  final pulumi.Input<String?>? imageName,

  /// Gets or sets the container image tag.
  final pulumi.Input<String?>? imageTag,

  /// Class for ACR Properties.
  final pulumi.Input<ACRPropertiesResponse?>? registryProperties,

  /// Gets or sets the RunId.
  final pulumi.Input<String?>? runId,

  /// Gets or sets the RunStatus.
  final pulumi.Input<String?>? runStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockerfile': ?dockerfile,
      'id': id,
      'imageName': ?imageName,
      'imageTag': ?imageTag,
      'registryProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ACRPropertiesResponse,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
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
        ACRPropertiesResponse.fromMap,
      ),
      runId: pulumi.decodeOptionalInput(map['runId'], pulumi.decodeString),
      runStatus: pulumi.decodeOptionalInput(
        map['runStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
