// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'helm_artifact_profile_response.dart';
import 'referenced_resource_response.dart';

/// Azure arc kubernetes artifact profile properties.
class const AzureArcKubernetesArtifactProfileResponse({
  /// The reference to artifact store.
  final pulumi.Input<ReferencedResourceResponse?>? artifactStore,

  /// Helm artifact profile.
  final pulumi.Input<HelmArtifactProfileResponse?>? helmArtifactProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStore':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResourceResponse,
            Map<String, dynamic>
          >(artifactStore, (value) => value.toMap()),
      'helmArtifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HelmArtifactProfileResponse,
            Map<String, dynamic>
          >(helmArtifactProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStore: pulumi.decodeOptionalObjectInput(
        map['artifactStore'],
        ReferencedResourceResponse.fromMap,
      ),
      helmArtifactProfile: pulumi.decodeOptionalObjectInput(
        map['helmArtifactProfile'],
        HelmArtifactProfileResponse.fromMap,
      ),
    );
  }
}
