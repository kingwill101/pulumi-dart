// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_operator_nexus_arm_template_artifact_profile_response.dart';
import 'azure_operator_nexus_arm_template_deploy_mapping_rule_profile_response.dart';
import 'depends_on_profile_response.dart';

/// Azure Operator Distributed Services network function Template application definition.
class const AzureOperatorNexusNetworkFunctionArmTemplateApplicationResponse({
  /// Azure Operator Distributed Services Template artifact profile.
  final pulumi.Input<AzureOperatorNexusArmTemplateArtifactProfileResponse?>?
  artifactProfile,

  /// The artifact type.
  /// Expected value is 'ArmTemplate'.
  required final pulumi.Input<String> artifactType,

  /// Depends on profile definition.
  final pulumi.Input<DependsOnProfileResponse?>? dependsOnProfile,

  /// Deploy mapping rule profile.
  final pulumi.Input<
    AzureOperatorNexusArmTemplateDeployMappingRuleProfileResponse?
  >?
  deployParametersMappingRuleProfile,

  /// The name of the network function application.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureOperatorNexusArmTemplateArtifactProfileResponse,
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
            AzureOperatorNexusArmTemplateDeployMappingRuleProfileResponse,
            Map<String, dynamic>
          >(deployParametersMappingRuleProfile, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactProfile: pulumi.decodeOptionalObjectInput(
        map['artifactProfile'],
        AzureOperatorNexusArmTemplateArtifactProfileResponse.fromMap,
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
        AzureOperatorNexusArmTemplateDeployMappingRuleProfileResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
