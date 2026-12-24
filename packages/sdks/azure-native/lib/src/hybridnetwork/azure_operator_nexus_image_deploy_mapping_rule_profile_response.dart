// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_mapping_rule_profile_response.dart';

/// Azure Operator Distributed Services image deploy mapping rule profile.
class const AzureOperatorNexusImageDeployMappingRuleProfileResponse({
  /// The application enablement.
  final pulumi.Input<String?>? applicationEnablement,

  /// The vhd mapping rule profile.
  final pulumi.Input<ImageMappingRuleProfileResponse?>? imageMappingRuleProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEnablement': ?applicationEnablement,
      'imageMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ImageMappingRuleProfileResponse,
            Map<String, dynamic>
          >(imageMappingRuleProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEnablement: pulumi.decodeOptionalInput(
        map['applicationEnablement'],
        pulumi.decodeString,
      ),
      imageMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['imageMappingRuleProfile'],
        ImageMappingRuleProfileResponse.fromMap,
      ),
    );
  }
}
