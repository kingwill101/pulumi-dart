// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_artifact_profile.dart';
import 'referenced_resource.dart';

/// Azure Operator Distributed Services image artifact profile properties.
class const AzureOperatorNexusImageArtifactProfile({
  /// The reference to artifact store.
  final pulumi.Input<ReferencedResource?>? artifactStore,

  /// Image artifact profile.
  final pulumi.Input<ImageArtifactProfile?>? imageArtifactProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStore':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResource,
            Map<String, dynamic>
          >(artifactStore, (value) => value.toMap()),
      'imageArtifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ImageArtifactProfile,
            Map<String, dynamic>
          >(imageArtifactProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStore: pulumi.decodeOptionalObjectInput(
        map['artifactStore'],
        ReferencedResource.fromMap,
      ),
      imageArtifactProfile: pulumi.decodeOptionalObjectInput(
        map['imageArtifactProfile'],
        ImageArtifactProfile.fromMap,
      ),
    );
  }
}
