// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_mapping_rule_profile.dart';

/// Azure Operator Distributed Services image deploy mapping rule profile.
class const AzureOperatorNexusImageDeployMappingRuleProfile({
  /// The application enablement.
  final pulumi.Input<dynamic>? applicationEnablement,

  /// The vhd mapping rule profile.
  final pulumi.Input<ImageMappingRuleProfile?>? imageMappingRuleProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEnablement': ?applicationEnablement,
      'imageMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ImageMappingRuleProfile,
            Map<String, dynamic>
          >(imageMappingRuleProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEnablement: pulumi.decodeOptionalInput(
        map['applicationEnablement'],
        (value) => value,
      ),
      imageMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['imageMappingRuleProfile'],
        ImageMappingRuleProfile.fromMap,
      ),
    );
  }
}
