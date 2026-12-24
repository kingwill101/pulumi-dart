// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_template_artifact_profile_response.dart';
import 'referenced_resource_response.dart';

/// Azure Operator Distributed Services vhd artifact profile properties.
class const AzureOperatorNexusArmTemplateArtifactProfileResponse({
  /// The reference to artifact store.
  final pulumi.Input<ReferencedResourceResponse?>? artifactStore,

  /// Template artifact profile.
  final pulumi.Input<ArmTemplateArtifactProfileResponse?>?
  templateArtifactProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStore':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResourceResponse,
            Map<String, dynamic>
          >(artifactStore, (value) => value.toMap()),
      'templateArtifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ArmTemplateArtifactProfileResponse,
            Map<String, dynamic>
          >(templateArtifactProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStore: pulumi.decodeOptionalObjectInput(
        map['artifactStore'],
        ReferencedResourceResponse.fromMap,
      ),
      templateArtifactProfile: pulumi.decodeOptionalObjectInput(
        map['templateArtifactProfile'],
        ArmTemplateArtifactProfileResponse.fromMap,
      ),
    );
  }
}
