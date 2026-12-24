// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'referenced_resource_response.dart';
import 'vhd_image_artifact_profile_response.dart';

/// Azure vhd artifact profile properties.
class const AzureCoreVhdImageArtifactProfileResponse({
  /// The reference to artifact store.
  final pulumi.Input<ReferencedResourceResponse?>? artifactStore,

  /// Vhd artifact profile.
  final pulumi.Input<VhdImageArtifactProfileResponse?>? vhdArtifactProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStore':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResourceResponse,
            Map<String, dynamic>
          >(artifactStore, (value) => value.toMap()),
      'vhdArtifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VhdImageArtifactProfileResponse,
            Map<String, dynamic>
          >(vhdArtifactProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStore: pulumi.decodeOptionalObjectInput(
        map['artifactStore'],
        ReferencedResourceResponse.fromMap,
      ),
      vhdArtifactProfile: pulumi.decodeOptionalObjectInput(
        map['vhdArtifactProfile'],
        VhdImageArtifactProfileResponse.fromMap,
      ),
    );
  }
}
