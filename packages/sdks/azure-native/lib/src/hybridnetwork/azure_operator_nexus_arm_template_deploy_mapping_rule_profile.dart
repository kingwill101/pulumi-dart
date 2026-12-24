// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_template_mapping_rule_profile.dart';

/// Azure Operator Distributed Services template deploy mapping rule profile.
class const AzureOperatorNexusArmTemplateDeployMappingRuleProfile({
  /// The application enablement.
  final pulumi.Input<dynamic>? applicationEnablement,

  /// The template mapping rule profile.
  final pulumi.Input<ArmTemplateMappingRuleProfile?>?
  templateMappingRuleProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEnablement': ?applicationEnablement,
      'templateMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ArmTemplateMappingRuleProfile,
            Map<String, dynamic>
          >(templateMappingRuleProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEnablement: pulumi.decodeOptionalInput(
        map['applicationEnablement'],
        (value) => value,
      ),
      templateMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['templateMappingRuleProfile'],
        ArmTemplateMappingRuleProfile.fromMap,
      ),
    );
  }
}
