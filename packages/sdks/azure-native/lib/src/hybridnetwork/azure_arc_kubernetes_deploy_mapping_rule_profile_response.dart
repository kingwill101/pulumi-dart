// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'helm_mapping_rule_profile_response.dart';

/// Azure arc kubernetes deploy mapping rule profile.
class const AzureArcKubernetesDeployMappingRuleProfileResponse({
  /// The application enablement.
  final pulumi.Input<String?>? applicationEnablement,

  /// The helm mapping rule profile.
  final pulumi.Input<HelmMappingRuleProfileResponse?>? helmMappingRuleProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEnablement': ?applicationEnablement,
      'helmMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HelmMappingRuleProfileResponse,
            Map<String, dynamic>
          >(helmMappingRuleProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEnablement: pulumi.decodeOptionalInput(
        map['applicationEnablement'],
        pulumi.decodeString,
      ),
      helmMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['helmMappingRuleProfile'],
        HelmMappingRuleProfileResponse.fromMap,
      ),
    );
  }
}
