// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'helm_artifact_profile.dart';
import 'referenced_resource.dart';

/// Azure arc kubernetes artifact profile properties.
class const AzureArcKubernetesArtifactProfile({
  /// The reference to artifact store.
  final pulumi.Input<ReferencedResource?>? artifactStore,

  /// Helm artifact profile.
  final pulumi.Input<HelmArtifactProfile?>? helmArtifactProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStore':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResource,
            Map<String, dynamic>
          >(artifactStore, (value) => value.toMap()),
      'helmArtifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HelmArtifactProfile,
            Map<String, dynamic>
          >(helmArtifactProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStore: pulumi.decodeOptionalObjectInput(
        map['artifactStore'],
        ReferencedResource.fromMap,
      ),
      helmArtifactProfile: pulumi.decodeOptionalObjectInput(
        map['helmArtifactProfile'],
        HelmArtifactProfile.fromMap,
      ),
    );
  }
}
