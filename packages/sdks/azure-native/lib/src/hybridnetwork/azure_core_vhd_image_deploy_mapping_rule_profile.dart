// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vhd_image_mapping_rule_profile.dart';

/// Azure vhd deploy mapping rule profile.
class const AzureCoreVhdImageDeployMappingRuleProfile({
  /// The application enablement.
  final pulumi.Input<dynamic>? applicationEnablement,

  /// The vhd mapping rule profile.
  final pulumi.Input<VhdImageMappingRuleProfile?>? vhdImageMappingRuleProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEnablement': ?applicationEnablement,
      'vhdImageMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VhdImageMappingRuleProfile,
            Map<String, dynamic>
          >(vhdImageMappingRuleProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEnablement: pulumi.decodeOptionalInput(
        map['applicationEnablement'],
        (value) => value,
      ),
      vhdImageMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['vhdImageMappingRuleProfile'],
        VhdImageMappingRuleProfile.fromMap,
      ),
    );
  }
}
