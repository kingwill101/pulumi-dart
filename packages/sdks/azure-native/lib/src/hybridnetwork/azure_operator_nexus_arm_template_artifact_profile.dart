// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_template_artifact_profile.dart';
import 'referenced_resource.dart';

/// Azure Operator Distributed Services vhd artifact profile properties.
class const AzureOperatorNexusArmTemplateArtifactProfile({
  /// The reference to artifact store.
  final pulumi.Input<ReferencedResource?>? artifactStore,

  /// Template artifact profile.
  final pulumi.Input<ArmTemplateArtifactProfile?>? templateArtifactProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStore':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResource,
            Map<String, dynamic>
          >(artifactStore, (value) => value.toMap()),
      'templateArtifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ArmTemplateArtifactProfile,
            Map<String, dynamic>
          >(templateArtifactProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStore: pulumi.decodeOptionalObjectInput(
        map['artifactStore'],
        ReferencedResource.fromMap,
      ),
      templateArtifactProfile: pulumi.decodeOptionalObjectInput(
        map['templateArtifactProfile'],
        ArmTemplateArtifactProfile.fromMap,
      ),
    );
  }
}
