// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_template_mapping_rule_profile_response.dart';

/// Azure Operator Distributed Services template deploy mapping rule profile.
class const AzureOperatorNexusArmTemplateDeployMappingRuleProfileResponse({
  /// The application enablement.
  final pulumi.Input<String?>? applicationEnablement,

  /// The template mapping rule profile.
  final pulumi.Input<ArmTemplateMappingRuleProfileResponse?>?
  templateMappingRuleProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEnablement': ?applicationEnablement,
      'templateMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ArmTemplateMappingRuleProfileResponse,
            Map<String, dynamic>
          >(templateMappingRuleProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEnablement: pulumi.decodeOptionalInput(
        map['applicationEnablement'],
        pulumi.decodeString,
      ),
      templateMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['templateMappingRuleProfile'],
        ArmTemplateMappingRuleProfileResponse.fromMap,
      ),
    );
  }
}
