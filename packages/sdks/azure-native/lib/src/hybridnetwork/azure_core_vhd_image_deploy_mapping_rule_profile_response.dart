// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vhd_image_mapping_rule_profile_response.dart';

/// Azure vhd deploy mapping rule profile.
class const AzureCoreVhdImageDeployMappingRuleProfileResponse({
  /// The application enablement.
  final pulumi.Input<String?>? applicationEnablement,

  /// The vhd mapping rule profile.
  final pulumi.Input<VhdImageMappingRuleProfileResponse?>?
  vhdImageMappingRuleProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEnablement': ?applicationEnablement,
      'vhdImageMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VhdImageMappingRuleProfileResponse,
            Map<String, dynamic>
          >(vhdImageMappingRuleProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEnablement: pulumi.decodeOptionalInput(
        map['applicationEnablement'],
        pulumi.decodeString,
      ),
      vhdImageMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['vhdImageMappingRuleProfile'],
        VhdImageMappingRuleProfileResponse.fromMap,
      ),
    );
  }
}
