// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_core_arm_template_artifact_profile.dart';
import 'azure_core_arm_template_deploy_mapping_rule_profile.dart';
import 'depends_on_profile.dart';

/// Azure core network function Template application definition.
class const AzureCoreNetworkFunctionArmTemplateApplication({
  /// Azure template artifact profile.
  final pulumi.Input<AzureCoreArmTemplateArtifactProfile?>? artifactProfile,

  /// The artifact type.
  /// Expected value is 'ArmTemplate'.
  required final pulumi.Input<String> artifactType,

  /// Depends on profile definition.
  final pulumi.Input<DependsOnProfile?>? dependsOnProfile,

  /// Deploy mapping rule profile.
  final pulumi.Input<AzureCoreArmTemplateDeployMappingRuleProfile?>?
  deployParametersMappingRuleProfile,

  /// The name of the network function application.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureCoreArmTemplateArtifactProfile,
            Map<String, dynamic>
          >(artifactProfile, (value) => value.toMap()),
      'artifactType': artifactType,
      'dependsOnProfile':
          ?pulumi.Input.mapOptionalInputValue<
            DependsOnProfile,
            Map<String, dynamic>
          >(dependsOnProfile, (value) => value.toMap()),
      'deployParametersMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureCoreArmTemplateDeployMappingRuleProfile,
            Map<String, dynamic>
          >(deployParametersMappingRuleProfile, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactProfile: pulumi.decodeOptionalObjectInput(
        map['artifactProfile'],
        AzureCoreArmTemplateArtifactProfile.fromMap,
      ),
      artifactType: pulumi.decodeInput(
        map['artifactType'],
        pulumi.decodeString,
      ),
      dependsOnProfile: pulumi.decodeOptionalObjectInput(
        map['dependsOnProfile'],
        DependsOnProfile.fromMap,
      ),
      deployParametersMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['deployParametersMappingRuleProfile'],
        AzureCoreArmTemplateDeployMappingRuleProfile.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
