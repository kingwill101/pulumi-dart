// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_parameter_properties_response.dart';

/// Properties of an artifact.
class const ArtifactInstallPropertiesResponse({
  /// The artifact's identifier.
  final pulumi.Input<String?>? artifactId,

  /// The artifact's title.
  final pulumi.Input<String?>? artifactTitle,

  /// The status message from the deployment.
  final pulumi.Input<String?>? deploymentStatusMessage,

  /// The time that the artifact starts to install on the virtual machine.
  final pulumi.Input<String?>? installTime,

  /// The parameters of the artifact.
  final pulumi.Input<List<ArtifactParameterPropertiesResponse>?>? parameters,

  /// The status of the artifact.
  final pulumi.Input<String?>? status,

  /// The status message from the virtual machine extension.
  final pulumi.Input<String?>? vmExtensionStatusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': ?artifactId,
      'artifactTitle': ?artifactTitle,
      'deploymentStatusMessage': ?deploymentStatusMessage,
      'installTime': ?installTime,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArtifactParameterPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ArtifactParameterPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'vmExtensionStatusMessage': ?vmExtensionStatusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeOptionalInput(
        map['artifactId'],
        pulumi.decodeString,
      ),
      artifactTitle: pulumi.decodeOptionalInput(
        map['artifactTitle'],
        pulumi.decodeString,
      ),
      deploymentStatusMessage: pulumi.decodeOptionalInput(
        map['deploymentStatusMessage'],
        pulumi.decodeString,
      ),
      installTime: pulumi.decodeOptionalInput(
        map['installTime'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ArtifactParameterPropertiesResponse.fromMap,
        ),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      vmExtensionStatusMessage: pulumi.decodeOptionalInput(
        map['vmExtensionStatusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
