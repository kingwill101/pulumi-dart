// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of an artifact deployment.
class const ArtifactDeploymentStatusPropertiesResponse({
  /// The total count of the artifacts that were successfully applied.
  final pulumi.Input<int?>? artifactsApplied,

  /// The deployment status of the artifact.
  final pulumi.Input<String?>? deploymentStatus,

  /// The total count of the artifacts that were tentatively applied.
  final pulumi.Input<int?>? totalArtifacts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactsApplied': ?artifactsApplied,
      'deploymentStatus': ?deploymentStatus,
      'totalArtifacts': ?totalArtifacts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactsApplied: pulumi.decodeOptionalInput(
        map['artifactsApplied'],
        pulumi.decodeInt,
      ),
      deploymentStatus: pulumi.decodeOptionalInput(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      totalArtifacts: pulumi.decodeOptionalInput(
        map['totalArtifacts'],
        pulumi.decodeInt,
      ),
    );
  }
}
