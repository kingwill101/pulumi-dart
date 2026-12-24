// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_artifact_profile_response.dart';
import 'referenced_resource_response.dart';

/// Azure Operator Distributed Services image artifact profile properties.
class const AzureOperatorNexusImageArtifactProfileResponse({
  /// The reference to artifact store.
  final pulumi.Input<ReferencedResourceResponse?>? artifactStore,

  /// Image artifact profile.
  final pulumi.Input<ImageArtifactProfileResponse?>? imageArtifactProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStore':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResourceResponse,
            Map<String, dynamic>
          >(artifactStore, (value) => value.toMap()),
      'imageArtifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ImageArtifactProfileResponse,
            Map<String, dynamic>
          >(imageArtifactProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStore: pulumi.decodeOptionalObjectInput(
        map['artifactStore'],
        ReferencedResourceResponse.fromMap,
      ),
      imageArtifactProfile: pulumi.decodeOptionalObjectInput(
        map['imageArtifactProfile'],
        ImageArtifactProfileResponse.fromMap,
      ),
    );
  }
}
