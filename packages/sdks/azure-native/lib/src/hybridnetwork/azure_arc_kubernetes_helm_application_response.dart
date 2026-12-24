// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_kubernetes_artifact_profile_response.dart';
import 'azure_arc_kubernetes_deploy_mapping_rule_profile_response.dart';
import 'depends_on_profile_response.dart';

/// Azure arc kubernetes helm application configurations.
class const AzureArcKubernetesHelmApplicationResponse({
  /// Azure arc kubernetes artifact profile.
  final pulumi.Input<AzureArcKubernetesArtifactProfileResponse?>?
  artifactProfile,

  /// The artifact type.
  /// Expected value is 'HelmPackage'.
  required final pulumi.Input<String> artifactType,

  /// Depends on profile definition.
  final pulumi.Input<DependsOnProfileResponse?>? dependsOnProfile,

  /// Deploy mapping rule profile.
  final pulumi.Input<AzureArcKubernetesDeployMappingRuleProfileResponse?>?
  deployParametersMappingRuleProfile,

  /// The name of the network function application.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureArcKubernetesArtifactProfileResponse,
            Map<String, dynamic>
          >(artifactProfile, (value) => value.toMap()),
      'artifactType': artifactType,
      'dependsOnProfile':
          ?pulumi.Input.mapOptionalInputValue<
            DependsOnProfileResponse,
            Map<String, dynamic>
          >(dependsOnProfile, (value) => value.toMap()),
      'deployParametersMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureArcKubernetesDeployMappingRuleProfileResponse,
            Map<String, dynamic>
          >(deployParametersMappingRuleProfile, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactProfile: pulumi.decodeOptionalObjectInput(
        map['artifactProfile'],
        AzureArcKubernetesArtifactProfileResponse.fromMap,
      ),
      artifactType: pulumi.decodeInput(
        map['artifactType'],
        pulumi.decodeString,
      ),
      dependsOnProfile: pulumi.decodeOptionalObjectInput(
        map['dependsOnProfile'],
        DependsOnProfileResponse.fromMap,
      ),
      deployParametersMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['deployParametersMappingRuleProfile'],
        AzureArcKubernetesDeployMappingRuleProfileResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
